![PNS](https://raw.githubusercontent.com/pns-mam/mi1/master/logo-pns.png)

## MAM3

# Mathématiques de l'ingénieur.e 1
# 2026-27
# Exam CC no. 3

**Durée 2H00. Documents et objets connectés non autorisés. Tous les exercices sont indépendants. Le barème prévisionnel est indiqué pour chaque exercice.**

**Rendre sur des copies séparées les exercices 1 et 2 d'une part, 3 et 4 d'autre part.**

# Exercice 1 (4 points)
Soient $f = \chi_{[0,1]}$ et $g = \chi_{[0,2]}$.

## 1.1
Déterminer explicitement le produit de convolution $f*g$.

**Réponse.** On a $(f*g)(x) = \int_\mathbf{R} f(x-y)g(y)\,\mathrm{d}y = \int_\mathbf{R} \chi_{[x-1,x]}(y)\,\chi_{[0,2]}(y)\,\mathrm{d}y$, c'est-à-dire la longueur de $[x-1,x]\cap[0,2]$. Donc $f*g(x) = 0$ si $x\leq 0$ ou $x\geq 3$, $f*g(x) = x$ si $0\leq x\leq 1$, $f*g(x) = 1$ si $1\leq x\leq 2$, et $f*g(x) = 3-x$ si $2\leq x\leq 3$.

## 1.2
Calculer $\int_\mathbf{R} f*g\,\mathrm{d}x$ et le comparer à $\int_\mathbf{R} f\,\mathrm{d}x\int_\mathbf{R} g\,\mathrm{d}x$. Pourquoi cette égalité est-elle vraie pour $f$ et $g$ dans $L^1(\mathbf{R})$ ?

**Réponse.** L'aire sous le graphe vaut $\frac{1}{2} + 1 + \frac{1}{2} = 2 = 1\times 2 = \int_\mathbf{R} f\,\mathrm{d}x\int_\mathbf{R} g\,\mathrm{d}x$. En général, par Tonelli (puis Fubini), $\int_\mathbf{R}\int_\mathbf{R} f(x-y)g(y)\,\mathrm{d}y\,\mathrm{d}x = \int_\mathbf{R} g(y)\left(\int_\mathbf{R} f(x-y)\,\mathrm{d}x\right)\mathrm{d}y = \int_\mathbf{R} f\,\mathrm{d}x\int_\mathbf{R} g\,\mathrm{d}y$, par invariance de la mesure de Lebesgue par translation.

## 1.3
Calculer les transformées de Fourier $\hat{f}$ et $\hat{g}$ puis, pour $\xi\neq 0$, la transformée de Fourier de $f*g$ (avec $\hat{h}(\xi) = \int_\mathbf{R} h(x)e^{-2i\pi x\xi}\,\mathrm{d}x$).

**Réponse.** Pour $\xi\neq 0$, $\hat{f}(\xi) = \int_0^1 e^{-2i\pi x\xi}\,\mathrm{d}x = \frac{1-e^{-2i\pi\xi}}{2i\pi\xi}$ et $\hat{g}(\xi) = \frac{1-e^{-4i\pi\xi}}{2i\pi\xi}$. Comme $\widehat{f*g} = \hat{f}\hat{g}$, on obtient $\widehat{f*g}(\xi) = -\frac{(1-e^{-2i\pi\xi})(1-e^{-4i\pi\xi})}{4\pi^2\xi^2}$.

# Exercice 2 (6 points)
Pour $R>0$, on pose
$$ I_R = \int_0^R \frac{\sin x}{x}\,\mathrm{d}x. $$
On se propose de calculer $\lim_{R\to\infty} I_R$ (la fonction $x\mapsto \sin x/x$ n'est pas intégrable sur $]0,+\infty[$, cette limite est donc une intégrale impropre).

## 2.1
Justifier que $I_R$ est bien défini, et que pour tout $x>0$,
$$ \frac{1}{x} = \int_0^\infty e^{-tx}\,\mathrm{d}t. $$

**Réponse.** On a $|\sin x/x|\leq 1$ sur $]0,R]$, donc $\sin x/x$ est intégrable sur $]0,R]$. Pour $x>0$, $\int_0^\infty e^{-tx}\,\mathrm{d}t = \left[-e^{-tx}/x\right]_0^\infty = 1/x$.

## 2.2
Montrer que
$$ I_R = \int_0^\infty \left(\int_0^R \sin x\, e^{-tx}\,\mathrm{d}x\right)\mathrm{d}t. $$

**Réponse.** D'après 2.1, $I_R = \int_0^R \int_0^\infty \sin x\, e^{-tx}\,\mathrm{d}t\,\mathrm{d}x$. Par Tonelli, $\int_0^R\int_0^\infty |\sin x|\,e^{-tx}\,\mathrm{d}t\,\mathrm{d}x = \int_0^R |\sin x|/x\,\mathrm{d}x \leq R < \infty$, donc $(x,t)\mapsto \sin x\,e^{-tx}$ est intégrable sur $]0,R]\times\mathbf{R}_+$ et Fubini permet d'intervertir les intégrales.

## 2.3
Calculer $\int_0^R \sin x\, e^{-tx}\,\mathrm{d}x$ pour $t\geq 0$ et en déduire
$$ I_R = \int_0^\infty \frac{1 - e^{-tR}(t\sin R + \cos R)}{1+t^2}\,\mathrm{d}t. $$

**Réponse.** Une primitive de $x\mapsto \sin x\,e^{-tx}$ est $-e^{-tx}(t\sin x + \cos x)/(1+t^2)$ (ou bien on prend la partie imaginaire de $\int_0^R e^{(i-t)x}\,\mathrm{d}x$). Entre $0$ et $R$, on obtient $\left(1 - e^{-tR}(t\sin R + \cos R)\right)/(1+t^2)$, d'où la formule avec 2.2.

## 2.4
Montrer que $\lim_{R\to\infty} I_R = \pi/2$. On pourra remarquer que $(1+t)/(1+t^2)\leq 2$ pour $t\geq 0$.

**Réponse.** Comme $|t\sin R+\cos R|\leq 1+t \leq 2(1+t^2)$, le terme en $e^{-tR}$ est majoré en valeur absolue par $2e^{-tR}$, d'intégrale $2/R$ sur $\mathbf{R}_+$, qui tend vers $0$. Donc $I_R = \int_0^\infty \frac{\mathrm{d}t}{1+t^2} + o(1)$ et $\lim_{R\to\infty} I_R = \left[\arctan t\right]_0^\infty = \pi/2$.

# Exercice 3 (4 points)

## 3.1
Montrer que pour tout $x>0$,
$$ \frac{x}{e^x-1} = \sum_{n\geq 1} x\,e^{-nx}. $$

**Réponse.** Pour $x>0$, $0<e^{-x}<1$ et $\sum_{n\geq 1} e^{-nx} = e^{-x}/(1-e^{-x}) = 1/(e^x-1)$. On multiplie par $x$.

## 3.2
Calculer $\int_0^\infty x\,e^{-nx}\,\mathrm{d}x$ pour $n\geq 1$, puis montrer que l'intégrale ci-dessous est bien définie et la calculer, sachant que $\sum_{n\geq 1} 1/n^2 = \pi^2/6$ :
$$ \int_0^\infty \frac{x}{e^x-1}\,\mathrm{d}x. $$

**Réponse.** Par le changement de variable $y=nx$, $\int_0^\infty x\,e^{-nx}\,\mathrm{d}x = \frac{1}{n^2}\int_0^\infty y\,e^{-y}\,\mathrm{d}y = \frac{1}{n^2}$. Les termes de la série de 3.1 étant positifs, Tonelli donne $\int_0^\infty \frac{x}{e^x-1}\,\mathrm{d}x = \sum_{n\geq 1}\int_0^\infty x\,e^{-nx}\,\mathrm{d}x = \sum_{n\geq 1}\frac{1}{n^2} = \frac{\pi^2}{6} < \infty$.

# Exercice 4 (6 points)

Si $X$ est une variable aléatoire réelle de densité $p$, on note $E(X) = \int_\mathbf{R} x\,p(x)\,\mathrm{d}x$ son espérance. On note
$$ \varphi_X(\xi) = E\left(e^{-2i\pi\xi X}\right) = \int_\mathbf{R} e^{-2i\pi\xi x}p(x)\,\mathrm{d}x = \hat{p}(\xi),\quad \xi\in\mathbf{R}, $$
la transformée de Fourier de la loi de $X$.

Soit $X$ de densité $g(x) = e^{-x^2/2}/\sqrt{2\pi}$.

## 4.1
Montrer que $\varphi_X$ est dérivable et que $\varphi_X'(\xi) = -4\pi^2\xi\,\varphi_X(\xi)$. En déduire $\varphi_X$.

**Réponse.** Le module de $x\mapsto -2i\pi x\,e^{-2i\pi\xi x}g(x)$ est majoré par $2\pi|x|g(x)\in L^1(\mathbf{R})$, donc on peut dériver sous l'intégrale. Comme $xg(x) = -g'(x)$, une intégration par parties (le terme de bord est nul car $g(x)\to 0$ en $\pm\infty$) donne $\varphi_X'(\xi) = 2i\pi\int_\mathbf{R} g'(x)e^{-2i\pi\xi x}\,\mathrm{d}x = 2i\pi\cdot 2i\pi\xi\,\varphi_X(\xi) = -4\pi^2\xi\,\varphi_X(\xi)$. Avec $\varphi_X(0)=\int_\mathbf{R} g = 1$, la solution de cette équation différentielle linéaire est $\varphi_X(\xi) = e^{-2\pi^2\xi^2}$.

## 4.2
Soit $s>0$. La variable $sX$ a pour densité $x\mapsto g(x/s)/s$. Calculer sa transformée de Fourier $\varphi_{sX}$.

**Réponse.** Par le changement de variable $x = su$, $\varphi_{sX}(\xi) = \int_\mathbf{R} e^{-2i\pi\xi x}\,g(x/s)\,\frac{\mathrm{d}x}{s} = \int_\mathbf{R} e^{-2i\pi(s\xi)u}g(u)\,\mathrm{d}u = \varphi_X(s\xi) = e^{-2\pi^2s^2\xi^2}$.

## 4.3
Soient $X$ et $Y$ indépendantes, de densités respectives $p$ et $q$. On rappelle que $X+Y$ a pour densité le produit de convolution $p*q$. En déduire que $\varphi_{X+Y}(\xi) = \varphi_X(\xi)\,\varphi_Y(\xi)$.

**Réponse.** On a $\varphi_{X+Y} = \widehat{p*q} = \hat{p}\,\hat{q} = \varphi_X\varphi_Y$, d'après la transformée de Fourier d'un produit de convolution de fonctions de $L^1(\mathbf{R})$.

## 4.4
Soient $X_1$ et $X_2$ indépendantes de densité $g$, et $a$, $b$ réels, $(a,b)\neq(0,0)$. Montrer que $aX_1+bX_2$ a pour densité $x\mapsto g(x/s)/s$, avec $s=\sqrt{a^2+b^2}$. On admettra que deux densités ayant la même transformée de Fourier sont égales.

**Réponse.** Par 4.3 appliquée à $aX_1$ et $bX_2$ (indépendantes), $\varphi_{aX_1+bX_2}(\xi) = \varphi_{aX_1}(\xi)\varphi_{bX_2}(\xi)$, et $\varphi_{aX_1}(\xi) = E(e^{-2i\pi(a\xi)X_1}) = \varphi_X(a\xi)$, de même pour $b$. Donc $\varphi_{aX_1+bX_2}(\xi) = e^{-2\pi^2(a^2+b^2)\xi^2} = e^{-2\pi^2s^2\xi^2}$, qui est d'après 4.2 la transformée de Fourier de $x\mapsto g(x/s)/s$. Deux densités de même transformée de Fourier étant égales, $aX_1+bX_2$ a pour densité $x\mapsto g(x/s)/s$.
