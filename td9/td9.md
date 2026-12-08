![PNS](https://raw.githubusercontent.com/pns-mam/mi1/master/logo-pns.png)

## MAM3

# Mathématiques de l'ingénieur.e 1

# 2026-27

# TD 9 - Convolution

## Exercice 1

### 1.1
Soient $f \in L^1(\mathbf{R})$ et $g \in L^\infty(\mathbf{R})$, montrer que $f * g$ est bien définie, que $f * g$ appartient à $L^\infty(\mathbf{R})$ et que

$$ ||f * g||_\infty \leq ||f||_1 \cdot ||g||_\infty. $$

### 1.2
Soient $f \in L^2(\mathbf{R})$ et $g \in L^2(\mathbf{R})$, montrer que $f * g$ est bien définie, que $f * g$ appartient à $L^\infty(\mathbf{R})$ et que

$$ ||f * g||_\infty \leq ||f||_2 \cdot ||g||_2. $$

## Exercice 2

Montrer que les produits de convolution ci-dessous sont bien définis et les calculer :

### 2.1

$$ \chi_{[0,1]} * \chi_{[0,1]} $$

### 2.2

$$ \chi_{[-a,a]} * \cos,\quad \chi_{[-a,a]} * \sin \quad (a > 0) $$

### 2.3

$$ f * H $$ 

pour $f \in L^1(\mathbf{R})$ et $H := \chi_{\mathbf{R}_+}$

## Exercice 3

### 3.1
Soient $f$ et $g$ dans $L^1(\mathbf{R})$, montrer que

$$ \widehat{f * g} = \widehat{f} \cdot \widehat{g}. $$

### 3.2
Déterminer la transformée de Fourier de $\chi_{[0,1]} * \chi_{[0,1]} * \chi_{[0,1]}$.

## Exercice 4 (intégrales de Borwein)

On pose $\operatorname{sinc}(t) := \sin(t)/t$ pour $t \neq 0$ et $\operatorname{sinc}(0) := 1$. Pour $n \in \mathbf{N}$, on pose $a_k := \dfrac{1}{2k+1}$ et

$$ I_n := \int_0^{+\infty} \prod_{k=0}^{n} \operatorname{sinc}(a_k x)\ \mathrm{d}x = \int_0^{+\infty} \operatorname{sinc}(x)\operatorname{sinc}\left(\frac{x}{3}\right)\cdots\operatorname{sinc}\left(\frac{x}{2n+1}\right)\mathrm{d}x. $$

Pour $n = 0$, c'est l'intégrale de Dirichlet, $I_0 = \pi/2$ (elle n'est convergente qu'au sens des intégrales généralisées). On suppose dans la suite $n \geq 1$ et l'on montre que $I_n = \pi/2$ pour $1 \leq n \leq 6$, mais que $I_7 < \pi/2$. La transformée de Fourier est définie comme dans le TD 8.

### 4.1
Pour $T > 0$, on pose $p_T := \dfrac{1}{T}\chi_{[-T/2,T/2]}$. Rappeler (exercice 2.1 du TD 8) la transformée de Fourier de $p_T$, puis montrer que pour tout $a > 0$,

$$ \operatorname{sinc}(ax) = \widehat{p_{a/\pi}}(x),\quad x \in \mathbf{R}. $$

### 4.2
On pose $T_k := a_k/\pi$ et $P_n := p_{T_0} * p_{T_1} * \cdots * p_{T_n}$. Montrer que $P_n \in L^1(\mathbf{R})$ et que

$$ \widehat{P_n}(x) = \prod_{k=0}^{n} \operatorname{sinc}(a_k x),\quad x \in \mathbf{R}. $$

*Indication :* exercice 3.1 et récurrence sur $n$.

### 4.3
Montrer que la fonction $x \mapsto \prod_{k=0}^{n} \operatorname{sinc}(a_k x)$ est intégrable sur $\mathbf{R}$ (on pourra utiliser $|\operatorname{sinc}(t)| \leq 1$ pour tout $t$, et $|\operatorname{sinc}(t)| \leq 1/|t|$ pour $t \neq 0$, avec $n \geq 1$). Montrer ensuite que

$$ I_n = \frac{1}{2}\int_{\mathbf{R}} \widehat{P_n}(x)\ \mathrm{d}x. $$

### 4.4
On admet que $P_n$ est continue. Déduire de la formule d'inversion de Fourier, prise en $0$, que $I_n = \dfrac{1}{2}P_n(0)$.

### 4.5
On pose $Q_n := p_{T_1} * \cdots * p_{T_n}$, de sorte que $P_n = p_{T_0} * Q_n$. Écrire $P_n(0)$ à l'aide de la définition du produit de convolution et montrer que

$$ P_n(0) = \frac{1}{T_0}\int_{-T_0/2}^{T_0/2} Q_n(t)\ \mathrm{d}t. $$

### 4.6
Soit $S_n := T_1 + \cdots + T_n$. Montrer que $Q_n \geq 0$, que

$$ \int_{\mathbf{R}} Q_n(t)\ \mathrm{d}t = 1, $$

et que $Q_n(t) = 0$ pour $|t| > S_n/2$.

*Indication :* récurrence sur $n$, en utilisant le théorème de Fubini pour l'intégrale, et la définition de $f * g$ pour le support.

### 4.7
Montrer que si $\displaystyle\sum_{k=1}^{n} a_k \leq 1$, alors $I_n = \pi/2$. Vérifier que c'est le cas pour $1 \leq n \leq 6$, en utilisant

$$ \frac{1}{3} + \frac{1}{5} + \frac{1}{7} + \frac{1}{9} + \frac{1}{11} + \frac{1}{13} = \frac{43024}{45045}\cdot $$

### 4.8
Pour $n = 7$, on a

$$ \sum_{k=1}^{7} a_k = \frac{46027}{45045} > 1. $$

On admet que $Q_7(t) > 0$ pour $|t| < S_7/2$. Montrer que $I_7 < \pi/2$.
