![PNS](https://raw.githubusercontent.com/pns-mam/mi1/master/logo-pns.png)

## MAM3

# Mathématiques de l'ingénieur.e 1
# 2025-26
# Exam CC no. 2

**Durée 2H00. Documents non autorisés. Tous les exercices sont indépendants.
Le barème prévisionnel est indiqué pour chaque exercice.**

**Rendre sur des copies séparées les exercices 1 et 2 d'une part, 3 et 4 d'autre part.** 

## Exo 1 (6 points)

Pour chacune des expressions ci-dessous (où $n \geq 1$) dire si la limite quand $n \to \infty$ existe et, le cas échéant, déterminer cette limite.

### 1.1
$$ \int_0^\infty \frac{1}{x^n + e^x}\,\mathrm{d}x $$

**Correction.** Soit $f_n(x)= \frac{1}{x^n + e^x}$. Si $0<x<1$, $\lim_{n\to \infty}f_n(x)= \frac{1}{e^x}$. Si $x>1$, $\lim_{n\to \infty}f_n(x)=0$. Pour tout $x\geq 0$, $f_n(x)\leq e^{-x}$ (qui est intégrable). Par le théorème de convergence dominée, 

$$
\lim_{n\to \infty} \int_0^\infty f_n(x)\,\mathrm{d}x =\int_0^\infty \lim_{n\to \infty}  f_n(x) \,\mathrm{d}x = \int_0^1 e^{-x}\,\mathrm{d}x = 1-1/e.
$$

### 1.2

$$ \int_0^\infty \frac{\ln(1+x/n)}{1+x^2}\,\mathrm{d}x $$

**Correction.** $\lim_{n\to \infty} \ln(1+x/n)=0$. De plus $\frac{\ln(1+x/n)}{1+x^2}\leq \frac{\ln(1+x)}{1+x^2}$. La fonction $x\mapsto \frac{\ln(1+x)}{1+x^2}$ est intégrable sur $[0,\infty[$: elle est bien bornée sur ce domaine et un équivalent en $+\infty$ est $\frac{\ln(x)}{x^2}$ qui est intégrable (c'est une intégrale de Bertrand).
Donc 

$$
\lim_{n\to \infty} \int_0^\infty \frac{\ln(1+x/n)}{1+x^2}\,\mathrm{d}x =0.
$$

### 1.3

$$ \int_0^n \frac{nx}{1+e^{x/n}}\,\mathrm{d}x $$

**Correction.** Soit $f_n(x) = \frac{nx}{1+e^{x/n}} \chi_{[0,n]}(x)$. On a $\frac{(n+1)x}{1+e^{x/(n+1)}}\geq  \frac{nx}{1+e^{x/n}}$ et $\chi_{[0,n+1]}(x)\geq  \chi_{[0,n]}(x)$. Donc $f_{n+1}(x)\geq f_n(x)$. Par ailleurs $\lim_{n\to \infty} f_n(x)=+\infty$ si $x>0$. Donc par le théorème de convergence monotone,


$$ \lim_{n\to \infty} \int_0^n \frac{nx}{1+e^{x/n}}\,\mathrm{d}x =+\infty.$$


# Exercice 2 (5 points)

Soit

$$ F(t) := \int_1^\infty \frac{\cos(tx)}{x}e^{-x}\ \mathrm{d}x,\quad t \in \mathbf{R}. $$

### 2.1
Montrer que l'on définit bien ainsi une fonction de $\mathbf{R}$ dans $\mathbf{R}$.

**Correction.** Pour tout $t\in \mathbf{R}, x\in ]1,+\infty[$, soit  $f(t,x)= \frac{\cos(tx)}{x}e^{-x}$. Pour $t\in \mathbf{R}$ fixé, quelque soit $x\in ]1,+\infty[$, $|f(t,x)|\leq e^{-x}$. Or $(x\mapsto e^{-x})\in L^1(1,+\infty)$, donc $x\mapsto f(t,x)\in  L^1(1,+\infty)$ également (toujours en fixant $t$). Donc l'intégrale $F(t)$ est bien définie et finie pour tout $t$.

### 2.2
Montrer que $F$ est dérivable sur $\mathbf{R}$ et calculer sa dérivée.

**Correction.** On a $\frac{\partial f}{\partial t}(t,x)=-\sin(t x)e^{-x}$. Encore une fois $|\frac{\partial f}{\partial t}(t,x)|\leq e^{-x}$, et $(x\mapsto e^{-x})\in L^1(1,+\infty)$. Donc le théorème de dérivation des intégrales à paramètre s'applique et 

$$ 
F'(t) = \int_1^\infty -\sin(t x)e^{-x} \ \mathrm{d}x =\Im \left(\int_1^\infty e^{-(1+it) x}\ \mathrm{d}x\right)=\Im \left( \frac{e^{-(1+it)}}{1+it}\right) = - \frac{t \cos t + \sin t}{e(1+t^2)}.
$$ 

### 2.3
En déduire une nouvelle expression de $F$.

**Correction.** Impossible car erreur dans l'énoncé.

# Exercice 3 (4 points)

## 3.1

Montrer que la fonction ci-dessous appartient à $L^1([0,\infty])$ : 

$$ f(x) := \frac{1}{x(1 + |\ln x|)^2}\,,\quad x > 0. $$

**Correction.** La fonction $f$ est continue et positive sur $]0,\infty[$, donc mesurable, et il suffit de calculer $\int_0^\infty f$ (théorème de Tonelli, ou changement de variable pour une fonction positive). Sur $]0,1]$, $|\ln x| = -\ln x$ ; le changement de variable $u=-\ln x$ (de $]0,1]$ dans $[0,\infty[$, $\mathrm{d}u = -\mathrm{d}x/x$) donne

$$
\int_0^1 \frac{\mathrm{d}x}{x(1 - \ln x)^2} = \int_0^\infty \frac{\mathrm{d}u}{(1+u)^2} = 1.
$$

Sur $[1,\infty[$, $|\ln x| = \ln x$ ; avec $u=\ln x$ ($\mathrm{d}u = \mathrm{d}x/x$),

$$
\int_1^\infty \frac{\mathrm{d}x}{x(1 + \ln x)^2} = \int_0^\infty \frac{\mathrm{d}u}{(1+u)^2} = 1.
$$

Donc $\int_0^\infty f = 2 < \infty$ et $f\in L^1([0,\infty])$.


## 3.2

Montrer que la fonction ci-dessous appartient à $L^{3/2}([0,\infty])$ : 

$$ g(x) := \frac{\sin x}{x(1 + x)}\,,\quad x > 0. $$

**Correction.** La fonction $g$ est continue sur $]0,\infty[$, donc mesurable. Comme $|\sin x|\leq x$ pour tout $x> 0$,

$$
|g(x)| \leq \frac{1}{1+x}, \qquad\text{donc}\qquad |g(x)|^{3/2} \leq \frac{1}{(1+x)^{3/2}}.
$$

Or $x\mapsto (1+x)^{-3/2}$ est intégrable sur $]0,\infty[$ :

$$
\int_0^\infty \frac{\mathrm{d}x}{(1+x)^{3/2}} = \Big[-2(1+x)^{-1/2}\Big]_0^\infty = 2.
$$

Donc $\int_0^\infty |g|^{3/2} \leq 2<\infty$, c'est-à-dire $g\in L^{3/2}([0,\infty])$, avec $\|g\|_{3/2}\leq 2^{2/3}$.


## 3.3

En déduire que $f^{1/3}g$ appartient à $L^1([0,\infty])$.

**Correction.** Prenons les exposants conjugués $p=3$ et $q=3/2$ ($\frac13+\frac23=1$). On a $|f^{1/3}|^3 = f\in L^1$ par 3.1, donc $f^{1/3}\in L^3([0,\infty])$, avec $\|f^{1/3}\|_3 = \|f\|_1^{1/3} = 2^{1/3}$. Par ailleurs $g\in L^{3/2}$ par 3.2. L'inégalité de Hölder donne alors $f^{1/3}g\in L^1([0,\infty])$ et

$$
\int_0^\infty |f^{1/3}g| \leq \|f^{1/3}\|_3\,\|g\|_{3/2} \leq 2^{1/3}\cdot 2^{2/3} = 2.
$$


# Exercice 4 (5 points)

## 4.1

On considère une suite d'applications mesurables $f_n : \mathbf{R} \to \mathbf{R}$. À l'aide du théorème de convergence monotone, montrer que

$$ \int_{\mathbf{R}} \sum_{n=0}^\infty |f_n(x)|\,\mathrm{d}x = \sum_{n=0}^\infty \int_{\mathbf{R}} |f_n(x)|\,\mathrm{d}x. $$

**Indication.** Considérer la suite d'applications $(\sum_{n=0}^N |f_n|)_N$ définie par les sommes partielles.

**Correction.** Pour $N\in\mathbf{N}$ on pose $S_N = \sum_{n=0}^N |f_n|$. Chaque $S_N$ est mesurable et positive, la suite $(S_N)_N$ est croissante (on ajoute des termes positifs) et converge simplement, en tout $x\in\mathbf{R}$, vers $S(x) = \sum_{n=0}^\infty |f_n(x)|\in[0,+\infty]$. Par le théorème de convergence monotone,

$$
\lim_{N\to\infty} \int_{\mathbf{R}} S_N(x)\,\mathrm{d}x = \int_{\mathbf{R}} S(x)\,\mathrm{d}x.
$$

Par linéarité de l'intégrale, $\int_{\mathbf{R}} S_N = \sum_{n=0}^N \int_{\mathbf{R}} |f_n|$, dont la limite quand $N\to\infty$ est $\sum_{n=0}^\infty \int_{\mathbf{R}} |f_n|$ (somme d'une série à termes positifs, éventuellement égale à $+\infty$). D'où l'égalité dans $[0,+\infty]$.


## 4.2

À l'aide du théorème de convergence dominée, en déduire que, sous l'hypothèse

$$ \sum_{n=0}^\infty \int_{\mathbf{R}} |f_n(x)|\,\mathrm{d}x < \infty, $$

on a 

$$ \int_{\mathbf{R}} \sum_{n=0}^\infty f_n(x)\,\mathrm{d}x = \sum_{n=0}^\infty \int_{\mathbf{R}} f_n(x)\,\mathrm{d}x. $$

**Correction.** Avec les notations de 4.1, l'hypothèse et 4.1 donnent $\int_{\mathbf{R}} S = \sum_{n} \int_{\mathbf{R}} |f_n| < \infty$. Donc $S\in L^1(\mathbf{R})$, et en particulier $S(x)<\infty$ pour presque tout $x$ : pour presque tout $x$, la série $\sum_n f_n(x)$ converge absolument, donc converge, et on note $f(x)$ sa somme. Chaque $f_n$ est intégrable, car $\int_{\mathbf{R}} |f_n| \leq \sum_k \int_{\mathbf{R}} |f_k| <\infty$.

Soit $F_N = \sum_{n=0}^N f_n$. Alors $F_N\to f$ presque partout, et pour tout $N$, $|F_N|\leq S_N\leq S$ avec $S\in L^1(\mathbf{R})$. Par le théorème de convergence dominée,

$$
\lim_{N\to\infty} \int_{\mathbf{R}} F_N = \int_{\mathbf{R}} f = \int_{\mathbf{R}} \sum_{n=0}^\infty f_n(x)\,\mathrm{d}x.
$$

Or $\int_{\mathbf{R}} F_N = \sum_{n=0}^N \int_{\mathbf{R}} f_n$, qui converge (absolument, car $|\int f_n|\leq \int |f_n|$) vers $\sum_{n=0}^\infty \int_{\mathbf{R}} f_n$. D'où l'égalité.


## 4.3

Déterminer

$$ \int_{\mathbf{R}} \sum_{n=0}^\infty \frac{1}{1 + (n+1)^4 x^2}\,\mathrm{d}x. $$

**Correction.** Soit $f_n(x) = \dfrac{1}{1+(n+1)^4x^2}$, continue et positive. Avec le changement de variable $u=(n+1)^2x$,

$$
\int_{\mathbf{R}} f_n(x)\,\mathrm{d}x = \frac{1}{(n+1)^2}\int_{\mathbf{R}} \frac{\mathrm{d}u}{1+u^2} = \frac{\pi}{(n+1)^2}.
$$

Comme $f_n=|f_n|$ et $\sum_{n=0}^\infty \frac{\pi}{(n+1)^2} = \pi\sum_{k=1}^\infty \frac{1}{k^2} = \frac{\pi^3}{6} <\infty$, l'hypothèse de 4.2 est satisfaite, et

$$
\int_{\mathbf{R}} \sum_{n=0}^\infty \frac{1}{1 + (n+1)^4 x^2}\,\mathrm{d}x = \sum_{n=0}^\infty \frac{\pi}{(n+1)^2} = \frac{\pi^3}{6}.
$$


