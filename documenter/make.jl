# Build of the course site with Documenter.jl into docs/ (GitHub Pages serves the folder /docs of main; see .github/workflows/pages.yml).
#
# The Markdown files of the repository are the only sources. They are copied (never moved) to
# documenter/src, which is generated and git-ignored, and adapted on the way:
#   - README.md becomes index.md;
#   - display math  $$ ... $$  becomes a ```math block (the form Documenter documents);
#   - logo URLs are replaced by the local logo-pns.png;
#   - tools/exclude.txt lists files kept off the site;
#   - after the build, docs/<dir>/index.html redirects to docs/<dir>/<dir>.html (the old addresses of the folder pages).
# Usage: julia --project=documenter documenter/make.jl
using Documenter

const ROOT = dirname(@__DIR__)
const SRC  = joinpath(@__DIR__, "src")
const SKIP = Set([".git", ".github", "docs", "tools", "documenter"])

excluded() = let f = joinpath(ROOT, "tools", "exclude.txt")
    isfile(f) ? Set(normpath(strip(l)) for l in eachline(f) if !isempty(strip(l)) && !startswith(l, "#")) : Set{String}()
end

const DISPLAY = r"^([ \t]*)\$\$(.*?)\$\$"ms

const LOGO = r"https?://[^\s)\"']*/logo-pns\.png"

function adapt(text, rel)
    up = join(fill("../", length(splitpath(rel)) - 1))
    text = replace(text, LOGO => string(up, "logo-pns.png"))
    # raw <img src=".." alt=".."> (not supported by Documenter) -> Markdown image
    text = replace(text, r"<img\s+[^>]*>" => function (tag)
        src = match(r"src=\"([^\"]*)\"", tag); alt = match(r"alt=\"([^\"]*)\"", tag)
        src === nothing ? tag : string("![", alt === nothing ? "" : alt[1], "](", src[1], ")")
    end)
    replace(text, DISPLAY => function (m)
        mm = match(DISPLAY, m)
        ind = mm.captures[1]
        string(ind, "```math\n", strip(mm.captures[2]), "\n", ind, "```")
    end)
end

function stage()
    rm(SRC; recursive=true, force=true)
    mkpath(SRC)
    skip = excluded()
    mds = String[]
    for (dir, dirs, files) in walkdir(ROOT)
        rel = relpath(dir, ROOT)
        top = first(splitpath(rel))
        (top in SKIP || (top != "." && startswith(top, "."))) && (empty!(dirs); continue)
        for f in files
            r = normpath(joinpath(rel, f))
            r in skip && continue
            ext = lowercase(splitext(f)[2])
            if ext == ".md"
                out = r == "README.md" ? "index.md" : r
                mkpath(dirname(joinpath(SRC, out)))
                write(joinpath(SRC, out), adapt(read(joinpath(ROOT, r), String), out))
                push!(mds, out)
            elseif ext in (".pdf", ".png", ".gif", ".jpg", ".jpeg", ".svg", ".csv")
                mkpath(dirname(joinpath(SRC, r)))
                cp(joinpath(ROOT, r), joinpath(SRC, r))
            end
        end
    end
    sort!(mds)
end

# Headings of the opening block of a page (# lines before the first paragraph), markup removed
function headings(md)
    hs = String[]
    for l in eachline(joinpath(SRC, md))
        s = strip(l)
        if startswith(s, "# ")
            push!(hs, replace(strip(s[3:end]), r"[*_`]" => ""))
        elseif isempty(s) || startswith(s, "## ") || startswith(s, "![")
            continue
        else
            break
        end
    end
    hs
end

const SUP = Dict{Char,String}('p' => "ᵖ", 'q' => "ᵠ", 'n' => "ⁿ", '1' => "¹", '2' => "²")
sup(m) = get(SUP, m[end] == '}' ? m[end-1] : m[end], string(m))
plain(t) = replace(replace(t, r"\^\{?.\}?" => sup), r"[\$\\]" => "")

# (section label, entry title) of a page in the sidebar, e.g. ("TD 1", "Propriétés qualitatives de quelques EDP")
function entry(md)
    hs = headings(md)
    stem = splitext(basename(md))[1]
    main = plain(isempty(hs) ? stem : last(hs))
    d = dirname(md)
    if startswith(d, "cm")
        return ("Cours", "Plan du cours")
    elseif startswith(d, "exam")
        corr = occursin(r"corrigé", main)
        base = strip(replace(main, r"\s*(:\s*corrigé|\(corrigé\))" => ""))
        yi = findfirst(h -> occursin(r"^\d{4}-\d{2}$", h), hs)
        yr = yi === nothing ? "" : " ($(hs[yi]))"
        return (base * yr, corr ? "Corrigé" : "Énoncé")
    end
    m = match(r"^(.+?) - (.+)$", main)
    label, sub = m === nothing ? (main, main) : (String(m[1]), String(m[2]))
    return (label, endswith(stem, "-sol") ? sub * " (solution)" : sub)
end

# Navigation: Accueil, then one section per course part (Cours, TD n, TP n, exams), each with the titles of its pages
function navigation(mds)
    rank(m) = (d = dirname(m); startswith(d, "cm") ? 0 : startswith(d, "td") ? 1 : startswith(d, "tp") ? 2 : 3)
    num(m) = (x = match(r"\d+", dirname(m)); x === nothing ? 0 : parse(Int, x.match))
    rest = sort(filter(!=("index.md"), mds); by = m -> (rank(m), num(m), dirname(m), occursin("-sol", basename(m)), m))
    labels = String[]
    groups = Dict{String,Vector{String}}()
    for m in rest
        l, _ = entry(m)
        l in labels || push!(labels, l)
        push!(get!(groups, l, String[]), m)
    end
    pages = Any["Accueil" => "index.md"]
    for l in labels
        ms = sort(groups[l]; by = m -> (occursin("-sol", basename(m)), basename(m) == "cm.md", length(m), m))
        titles = [entry(m)[2] for m in ms]
        for (i, m) in enumerate(ms)
            if count(==(titles[i]), titles) > 1
                v = replace(splitext(basename(m))[1], r"^[a-z]+\d*-?" => "", r"-?sol$" => "")
                isempty(v) || (titles[i] = replace(titles[i], r"\)$" => string(" ", v, ")")))
            end
        end
        push!(pages, l => [titles[i] => m for (i, m) in enumerate(ms)])
    end
    pages
end

mds = stage()

function site_title()
    h2 = h1 = ""
    for l in eachline(joinpath(SRC, "index.md"))
        startswith(l, "## ") && isempty(h2) && (h2 = strip(l[4:end]))
        startswith(l, "# ") && isempty(h1) && (h1 = replace(strip(l[3:end]), "*" => ""))
    end
    occursin(" - ", h2) ? h2 : string(h2, " – ", h1)
end

makedocs(;
    sitename = site_title(),
    source   = SRC,
    build    = joinpath(ROOT, "docs"),
    pages    = navigation(mds),
    format   = Documenter.HTML(;
        prettyurls = false,                    # pages open from a downloaded copy (file://)
        mathengine = Documenter.MathJax3(),    # same engine as the current pandoc site
        repolink   = "https://github.com/pns-mam/mi1",  # GitHub icon (top right) linking to the sources
        edit_link  = nothing,                  # sources are generated copies, no per-page "Edit on GitHub"
        size_threshold = nothing,
        size_threshold_warn = nothing,
    ),
    remotes   = nothing,
    doctest   = false,
    checkdocs = :none,
    warnonly  = true,                          # preview: report problems, do not fail
)

# Old addresses: <dir>/ was the page of the folder, it is now <dir>/<dir>.html
touch(joinpath(ROOT, "docs", ".nojekyll"))
for m in mds
    d = dirname(m)
    (d == "" || splitext(basename(m))[1] != basename(d)) && continue
    idx = joinpath(ROOT, "docs", d, "index.html")
    isfile(idx) || write(idx, "<!DOCTYPE html><meta charset=\"utf-8\"><meta http-equiv=\"refresh\" content=\"0; url=$(basename(d)).html\"><a href=\"$(basename(d)).html\">$(basename(d)).html</a>\n")
end
