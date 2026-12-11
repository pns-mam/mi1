![PNS](https://raw.githubusercontent.com/pns-mam/mi1/master/logo-pns.png)

## MAM3

# Mathématiques de l'ingénieur.e 1
# 2026-27
# Exam CC no. 2

**Durée 2H00. Documents et objets connectés non autorisés. Tous les exercices sont indépendants. Le barème prévisionnel est indiqué pour chaque exercice.**

**Rendre sur des copies séparées les exercices 1 et 2 d'une part, l'exercice 3 d'autre part.**

# Exercice 1 (6 points)

Déterminer si les limites ci-dessous existent et, le cas échéant, les calculer.

## 1.1

$$ \lim_{n\to+\infty} \int_0^{+\infty} \frac{\ln(1+x^n)}{1+n\,x^2}\,\mathrm{d}x $$

**Réponse.** Posons $h_n(x)=\dfrac{\ln(1+x^n)}{1+n x^2}\ge0$. Si $0\le x<1$, $h_n(x)\le\ln(1+x^n)\to0$ ; si $x=1$, $h_n(1)=\dfrac{\ln2}{1+n}\to0$ ; si $x>1$, $\ln(1+x^n)=n\ln x+\ln(1+x^{-n})$, donc
$$ h_n(x)=\frac{n\ln x+\ln(1+x^{-n})}{1+n x^2}\longrightarrow \frac{\ln x}{x^2}\cdot $$
Pour $x\le1$, $h_n\le\ln 2$ ; pour $x>1$, $1+x^n\le 2x^n$ et $1+nx^2\ge\max(x^2,nx^2)$ donnent
$$ h_n(x)\le \frac{\ln 2}{x^2}+\frac{n\ln x}{n x^2}=\frac{\ln(2x)}{x^2}\cdot $$
Ces bornes sont intégrables. Par convergence dominée, la limite vaut
$$ \int_1^{+\infty}\frac{\ln x}{x^2}\,\mathrm{d}x=\Big[-\frac{\ln x+1}{x}\Big]_1^{+\infty}=1. $$

## 1.2

$$ \lim_{n\to+\infty} \int_0^{+\infty} \frac{\sin(x^n)}{x^n}\,\mathrm{d}x, \quad n \geq 2 $$

**Réponse.** Posons $\operatorname{sinc}(u)=\frac{\sin u}{u}$, de sorte que $|\operatorname{sinc}|\le1$, et $u_n(x)=\operatorname{sinc}(x^n)$. On a $|u_n|\le1$ sur $]0,1]$ et $|u_n(x)|\le x^{-n}\le x^{-2}$ sur $]1,+\infty[$ car $n\ge2$ : $u_n$ est dominée par $g=\mathbf 1_{]0,1]}+x^{-2}\mathbf 1_{]1,+\infty[}$, qui est intégrable. Si $0<x<1$, $x^n\to0$ et $u_n(x)\to1$ ; si $x>1$, $u_n(x)\to0$. Par convergence dominée, la limite vaut $\displaystyle\int_0^1\mathrm{d}x=1$.

## 1.3

$$ \lim_{n\to+\infty} \int_0^{+\infty} \frac{1-e^{-nx}}{\sqrt{x}\,(1+x)}\,\mathrm{d}x $$

**Réponse.** Posons $f_n(x)=\dfrac{1-e^{-nx}}{\sqrt{x}\,(1+x)}\ge0$. Pour $x>0$, la suite $n\mapsto1-e^{-nx}$ croît vers $1$, donc $f_n\uparrow f$ avec $f(x)=\dfrac{1}{\sqrt{x}\,(1+x)}$. Par convergence monotone, puis avec $x=t^2$,
$$ \lim_{n\to+\infty}\int_0^{+\infty}f_n=\int_0^{+\infty}\frac{\mathrm{d}x}{\sqrt{x}\,(1+x)}=\int_0^{+\infty}\frac{2\,\mathrm{d}t}{1+t^2}=\pi. $$

# Exercice 2 (8 points)

Pour $t\ge0$, on pose
$$ F(t)=\int_0^{+\infty} \frac{\arctan(tx)}{x\,(1+x^2)}\,\mathrm{d}x. $$

## 2.1

Montrer que $F$ est bien définie de $[0,+\infty[$ dans $\mathbf{R}$.

**Réponse.** Pour $t\ge0$ et $x>0$, comme $|\arctan u|\le|u|$,
$$ \Big|\frac{\arctan(tx)}{x(1+x^2)}\Big|\le\frac{t}{1+x^2}, $$
qui est intégrable sur $]0,+\infty[$ : donc $F(t)$ est bien défini. On peut aussi remarquer que, pour $t>0$, l'intégrande est mesurable et positif, donc $F(t)$ existe dans $[0,+\infty]$ ; la majoration ci-dessus en donne le caractère fini.

## 2.2

Montrer que $F$ est dérivable sur $]0,+\infty[$ et que, pour tout $t>0$,
$$ F'(t)=\int_0^{+\infty}\frac{\mathrm{d}x}{(1+t^2x^2)(1+x^2)}\cdot $$

**Réponse.** Posons $\varphi(t,x)=\dfrac{\arctan(tx)}{x(1+x^2)}$. Elle est intégrable en $x$ (question 2.1), de classe $C^1$ en $t$, avec $\partial\varphi(t,x)/\partial t=\dfrac{1}{(1+t^2x^2)(1+x^2)}$, et $0\le\partial\varphi(t,x)/\partial t\le\dfrac{1}{1+x^2}$, intégrable et indépendante de $t$. Le théorème de dérivation sous le signe intégral donne la dérivabilité de $F$ sur $]0,+\infty[$ et la formule annoncée.

## 2.3

Calculer $F'(t)$ pour $t>0$ et $t\ne1$. On pourra chercher une constante $A$ telle que $\dfrac{1}{(1+t^2x^2)(1+x^2)}$ se mette sous la forme
$$ \frac{1}{1-t^2}\Big(\frac{A}{1+x^2}-\frac{t^2}{1+t^2x^2}\Big). $$

**Réponse.** Pour $t>0$, $t\ne1$, $\dfrac{1}{1-t^2}\Big(\dfrac{A}{1+x^2}-\dfrac{t^2}{1+t^2x^2}\Big)=\dfrac{(A-t^2)+(A-1)t^2x^2}{(1-t^2)(1+x^2)(1+t^2x^2)}$, ce qui impose $A=1$. Comme $\int_0^{+\infty}\frac{\mathrm{d}x}{1+x^2}=\frac\pi2$ et $\int_0^{+\infty}\frac{t^2\,\mathrm{d}x}{1+t^2x^2}=t\,\frac\pi2$ (avec $u=tx$),
$$ F'(t)=\frac{1}{1-t^2}\cdot\frac\pi2\,(1-t)=\frac{\pi}{2(1+t)}\cdot $$

## 2.4

En déduire $F(t)$ pour tout $t\ge0$, puis la valeur de $\displaystyle\int_0^{+\infty}\frac{\arctan x}{x\,(1+x^2)}\,\mathrm{d}x$.

**Réponse.** D'après 2.3, $F(t)=\dfrac\pi2\ln(1+t)+C_1$ sur $]0,1[$ et $F(t)=\dfrac\pi2\ln(1+t)+C_2$ sur $]1,+\infty[$. La fonction $F$ est continue sur $[0,+\infty[$ (continuité sous l'intégrale, domination par $\frac{T}{1+x^2}$ sur $[0,T]$) et $F(0)=0$ ; en faisant $t\to0^+$ puis $t\to1$, on obtient $C_1=0$ puis $C_2=C_1=0$. Ainsi $F(t)=\dfrac\pi2\ln(1+t)$ pour tout $t\ge0$, et
$$ \int_0^{+\infty}\frac{\arctan x}{x\,(1+x^2)}\,\mathrm{d}x=F(1)=\frac\pi2\ln 2. $$

# Exercice 3 (6 points)

Soit $(X,\mathscr{B},\mu)$ un espace mesuré et $f$ une fonction mesurable. On définit l'ensemble
$$ I_f:=\{p\in[1,+\infty[\;:\; f\in L^p(\mu)\}. $$

## 3.1

Soient $p,q\in I_f$, avec $p\le q$, et $r\in[p,q]$. Montrer que
$$ |f|^r\le|f|^p+|f|^q. $$

**Indication.** Pour $x\in X$ donné, on raisonnera selon deux cas : $|f(x)|\le1$, ou $|f(x)|>1$.

**Réponse.** Fixons $x\in X$. Si $|f(x)|\le1$, comme $r\ge p$, on a $|f(x)|^r\le|f(x)|^p$. Si $|f(x)|>1$, comme $r\le q$, on a $|f(x)|^r\le|f(x)|^q$. Dans les deux cas, $|f(x)|^r\le\max\big(|f(x)|^p,|f(x)|^q\big)\le|f(x)|^p+|f(x)|^q$.

## 3.2

Soit $\theta\in\,]0,1[$. En posant
$$ r=(1-\theta)p+\theta q, $$
montrer, à l'aide de l'inégalité de Hölder, que
$$ \int_X|f|^r\,\mathrm{d}\mu\le\Big(\int_X|f|^p\,\mathrm{d}\mu\Big)^{1-\theta}\Big(\int_X|f|^q\,\mathrm{d}\mu\Big)^{\theta}. $$

**Réponse.** Posons $a=\dfrac1{1-\theta}$ et $b=\dfrac1\theta$ : ce sont des exposants conjugués ($\frac1a+\frac1b=1$). On écrit $|f|^r=|f|^{(1-\theta)p}\,|f|^{\theta q}$ et l'inégalité de Hölder donne
$$ \int_X|f|^{(1-\theta)p}|f|^{\theta q}\,\mathrm{d}\mu\le\Big(\int_X|f|^{(1-\theta)p\,a}\,\mathrm{d}\mu\Big)^{1/a}\Big(\int_X|f|^{\theta q\,b}\,\mathrm{d}\mu\Big)^{1/b}=\Big(\int_X|f|^{p}\,\mathrm{d}\mu\Big)^{1-\theta}\Big(\int_X|f|^{q}\,\mathrm{d}\mu\Big)^{\theta}. $$

## 3.3

On considère sur $\mathbf{R}_+^*$, muni de la mesure de Lebesgue, la fonction
$$ f(x)=\frac{1}{x\,(1+|\ln x|)^2}\cdot $$
Que vaut $I_f$ ? On pourra utiliser le changement de variable $x=e^s$.

**Réponse.** $I_f=\{1\}$. Avec le changement de variable $x=e^s$ ($\mathrm{d}x=e^s\mathrm{d}s$), pour tout $p\ge1$,
$$ \int_0^{+\infty}f(x)^p\,\mathrm{d}x=\int_{\mathbf{R}}\frac{e^{(1-p)s}}{(1+|s|)^{2p}}\,\mathrm{d}s. $$
Pour $p=1$, cette intégrale vaut $2\displaystyle\int_0^{+\infty}\frac{\mathrm{d}s}{(1+s)^2}=2<+\infty$, donc $1\in I_f$. Pour $p>1$, elle est minorée par sa partie sur $]-\infty,0]$, qui vaut, avec $s=-u$,
$$ \int_0^{+\infty}\frac{e^{(p-1)u}}{(1+u)^{2p}}\,\mathrm{d}u=+\infty, $$
car l'exponentielle l'emporte sur toute puissance de $u$. Donc $f\notin L^p$ pour $p>1$ ; comme $I_f\subset[1,+\infty[$, on obtient $I_f=\{1\}$.
