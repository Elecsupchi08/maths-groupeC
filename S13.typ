#import "@preview/frame-it:2.1.0": *
#import "@preview/xarrow:0.4.0": xarrow

#set text(
  font: "Carlito"
)

#set page(
  paper: "a4",
  numbering: "1",
  header: align(right)[
    Semaine 13 - Intégration
  ]
)

#set par(justify: true)

#let exerciseColor = rgb("#1b3992")
#let correctionColor = rgb("#76046e")
#let noteColor = rgb("#c4a36a")

#show title: set align(center)
#show title: set block(below: 1.2em)

#title[
  Correction S13 - Intégration
]

#grid(
  columns: (1fr),
  align(center)[
    #text(size: 13pt)[
      GILBERT--GUHUR Louka
    ]\
    #text(size: 11pt)[
      06/12/2026
    ]
  ]
)

#let (example, exercise, correction) = frames(
  example: ("Exemple", gray),
  exercise: ("Énoncé", exerciseColor),
  correction: ("Correction", rgb(0, 0, 0)),
)

#let custom-bg-style(title, tags, body, supplement, number, accent-color) = {
  block(
    width: 100%,
    fill: accent-color.lighten(90%),
    stroke: (left: 3pt + accent-color, top: 1pt + accent-color, bottom: 1pt + accent-color, right: 1pt + accent-color),
    inset: 10pt,
    radius: 4pt,
    align(left)[
      #grid(
        columns: (1fr, 1fr),
        text(size: 12pt)[*#title*],
        align(right)[(#number)]
      )
      #v(-3pt)
      #body
    ]
  )
}

#let heading-block(body, accent-color, text-color) = {
  box(
    fill: accent-color,
    inset: 5pt,
    radius: 4pt,
    text(fill: text-color)[#body]
  )
  h(5pt)
}

#let indic(body) = {
  heading-block(body, correctionColor, white)
}

#show: frame-style(custom-bg-style)

#show math.equation.where(block: false): it => box(
  inset: (y: 3pt),
  math.display(it)
)

#let framed(body) = {
  box(
    inset: 5pt,
    stroke: 1pt,
    body
  )
}

#let quote(accent-color, title: none, body) = {
  if title != none {
    block(
      sticky: true,
      radius: (top: 5pt),
      fill: accent-color.lighten(90%),
      stroke: (left: 3pt + accent-color, top: 1pt + accent-color, right: 1pt + accent-color),
      inset: 8pt,
    )[*#title*]
    v(-13.5pt)
  }
  block(
    breakable: true,
    width: 100%,
    fill: accent-color.lighten(90%),
    stroke: (left: 3pt + accent-color),
    inset: 10pt,
    body
  )
}

#let ntext(body) = text(font: "Carlito")[#body]

#let card = $op("card")$
#let intv(a, b) = $bracket.l.stroked #a, #b bracket.r.stroked$
#let imag = $op("Im")$

= Questions de cours (groupe C uniquement)

- Démonstration des deux théorèmes d'intégration des relations de comparaison (cas convergent et cas divergent)

= Exercices (groupe C uniquement)

#exercise[Exercice 16][
  Soit $I_n = integral_0^(pi/2) frac(sin((2n+1)t), sin(t)) dif t$ et $J_n = integral_0^(pi/2) frac(sin((2n+1)t), t) dif t$
  + Justifiez l'existence de ces intégrales.
  + Montrer que $I_n$ est constante.
  + Soit $phi.alt$ une fonction de classe $C^1$ sur $[0, pi/2]$. Montrer que $lim_(n -> +infinity) integral_0^(pi/2) phi.alt(t) sin((2n+1)t) dif t = 0$.
  + Montrer que $lim_(n -> infinity) (I_n - J_n) = 0$ et en déduire la valeur de $lim_(n -> infinity) J_n$.
  + En déduire la valeur d'une intégrale célèbre.
]

#quote(correctionColor, title: "Question 1")[
  #indic[Calcul de limites] On se donne $n in NN$
  $ (i) #h(8pt) frac(sin((2n+1)t), sin(t)) tilde frac((2n+1)t, t) = #framed[$2n + 1$] $
  $ (i i) #h(8pt) frac(sin((2n+1)t), t) tilde frac((2n+1)t, t) = #framed[$2n + 1$] $
  #indic[Définition] Ainsi, les deux fonctions sont #underline[prolongeables par continuité] en fonctions continues sur $[0, pi/2]$ donc les intégrales existent
]

#quote(correctionColor, title: "Question 2")[
  #indic[Calcul de la différence] Soit $n in NN^*$,
  $ I_n - I_(n-1) = integral_0^(pi/2) frac(sin((2n+1)t), sin(t)) dif t - integral_0^(pi/2) frac(sin((2n-1)t), sin(t)) dif t $
  $ = integral_0^(pi/2) frac(sin(2n t + t) - sin(2n t - t), sin(t)) dif t $
  $ = integral_0^(pi/2) frac(2cos(2n t) sin(t), sin(t)) dif t $
  $ = 2 integral_0^(pi/2) cos(2n t) dif t = 2 [1/(2n) sin(2n t)]_0^(pi/2) #framed[$= 0$] $
  Donc #framed[$I_n = I_(n-1)$]\
  #indic[Conclusion] On a $forall n in NN^*, I_n = I_(n-1)$\
  La suite $(I_n)$ est donc croissante et décroissante $arrow.double$ #framed[$(I_n)$ constante]
]

#quote(correctionColor, title: "Question 3")[
  #indic[Intégration par parties] On se donne $phi.alt in C^1([0, pi/2], RR)$ ainsi que $n in NN$ et on procède à une intégration par parties :
  $ integral_0^(pi/2) phi.alt(t) sin((2n+1)t) dif t = [phi.alt(t) (-1)/(2n+1) cos((2n+1)t) ]_0^(pi/2) + 1/(2n+1) integral_0^(pi/2) phi.alt'(t) cos((2n+1)t) dif t $
  $ = 1/(2n+1) phi.alt(0) + 1/(2n+1) integral_0^(pi/2) phi.alt'(t) cos((2n+1)t) dif t $
  #indic[Majoration de la fonction] On a $phi.alt'$ continue sur un segment donc bornée\
  On se donne ainsi $M = norm(phi.alt')_infinity in RR_+$ et on a :
  $ abs(integral_0^(pi/2) phi.alt'(t) cos((2n+1)t) dif t) <= pi/2 M $
  #indic[Calcul de la limite] De par la majoration précédente, on a :
  $ 1/(2n+1) integral_0^(pi/2) phi.alt'(t) cos((2n+1)t) dif t xarrow(n -> +infinity, position: #bottom) 0 $
  L'aute terme tend évidemment vers 0 également, d'où le résultat :
  $ #framed[$integral_0^(pi/2) phi.alt(t) sin((2n+1)t) dif t xarrow(n -> infinity, position: #bottom) 0$] $
]

#quote(correctionColor, title: "Question 4")[
  #indic[Calcul de la différence] Soit $n in NN$,
  $ I_n - J_n = integral_0^(pi/2) (1/(sin(t)) - 1/t) sin((2n+1)t) dif t = integral_0^(pi/2) (sin(t) - t)/(sin(t)t) sin((2n+1)t) dif t $
  #indic[Caractère $C^1$ de la fonction] L'objectif semble évident ici, nous devons montrer que :
  $ phi.alt : t mapsto (sin(t) - t)/(sin(t)t) $
  est de classe $C^1$ sur $[0, pi/2]$ afin de pouvoir appliquer la question précéndente\
  On commence par constater que $phi.alt$ est $C^1$ sur $lr(]0, pi/2])$ par somme produit et quotient\
  Montrons maintenant qu'elle est $C^1$ en $0$ également
  $ phi.alt(t) tilde frac(sin(t) - t, t^2) = frac(-t^3/6 + O(t^5), t^2) = -t/6 + o(t) #framed[$tilde -t/6$] $
  Donc $phi.alt$ #underline[prolongeable par continuité] en $0$, en posant $phi.alt(0) = 0$\
  De plus, si $t in lr(]0, pi/2])$,
  $ phi.alt'(t) = frac((cos(t) - 1)sin(t)t - (sin(t) - t)(cos(t)t + sin(t)), sin^2(t) t^2) $
  $ = frac(cos(t) t^2 - sin^2(t), sin^2(t) t^2) tilde frac(cos(t)t^2 - sin^2(t), t^4) = frac(t^2 - t^4/2 - t^2 + 2t^4/6 + O(t^6), t^4) $
  $ = -1/6 + o(1) #framed[$tilde -1/6$] $
  Donc, par le théorème du prolongement $C^1, phi.alt$ est $C^1$ en $0$, de déirivée $-1/6$\
  On a donc bien :
  $ phi.alt #ntext[(ainsi prolongée en $0$)] in C^1([0, pi/2], RR) $
  #indic[Lemme de Riemann-Lebesgue] On applique donc le résultat de la question précédente avec $phi.alt:$
  $ #framed[$I_n - J_n = integral_0^(pi/2) phi.alt(t) sin((2n+1)t) dif t xarrow(n -> infinity, position: #bottom) 0$] $
  #indic[Calcul de $I_0$] Il ne reste donc plus qu'à calculer $I_0$ pour déterminer la limite de $J_n$ :
  $ #framed[$lim_(n->+infinity) J_n = I_0 = integral_0^(pi/2) 1dif t = pi/2$] $
]

#quote(correctionColor, title: "Question 5")[
  #indic[Changement de variable] L'idée va être d'effectuer le changement de variable
  $ u = (2n+1)t $
  dans $J_n$ pour retrouver l'intégrale de Dirichlet :
  $ J_n = integral_0^(pi/2) frac(sin((2n+1)t), t) dif t = 1/(2n+1) integral_0^(frac((2n+1)pi, 2)) frac(sin(t), t/(2n+1)) dif t #framed[$= integral_0^(frac((2n+1)pi, 2)) sin(t)/t dif t$] $
  D'où :
  $ integral_0^(frac((2n+1)pi, 2)) sin(t)/t dif t xarrow(n -> +infinity, position: #bottom) pi/2 $
  #indic[Limite continue] Malheureusement, ce que l'on vient de montrer ne suffit pas pour conclure que l'intégrale de Dirichlet converge vers $pi/2$ car il nous faut faire tendre une variable continue $x$ et non pas seulement une variable discrète $n$\
  On note alors, si $x in RR$,
  $ n_x in ZZ, r_x in [0, pi[ #h(8pt) #ntext[tels que] x = frac((2n_x + 1)pi, 2) + r_x $
  On remarque d'abord que $n_x xarrow(x -> +infinity, position: #bottom) +infinity$ et on découpe maintenant l'intégrale :
  $ (i) #h(10pt) integral_0^x sin(t)/t dif t = integral_0^(frac((2n_x+1)pi, 2)) sin(t)/t dif t + integral_(frac((2n_x+1)pi, 2))^x sin(t)/t dif t $
  Or, si $t in [frac((2n_x+1)pi, 2), x]$,
  $ abs(sin(t)/t) <= 2/((2n_x + 1)pi) $
  Donc :
  $ abs(integral_(frac((2n_x+1)pi, 2))^x sin(t)/t dif t) <= (2r_x)/((2n_x + 1)pi) <= 2/(2n_x + 1) xarrow(n_x -> +infinity, position: #bottom) 0 $
  Dès lors, en réinjectant dans l'équation $(i)$, on obtient :
  $ #framed[$integral_0^x sin(t)/t dif t xarrow(x -> +infinity, position: #bottom) pi/2$] #ntext[, d'où la valeur de l'intégrale de Dirichlet :] #framed[$integral_0^(+infinity) sin(t)/t dif t = pi/2$] $
  #quote(noteColor)[
    _Remarque : Redémontrer que l'intégrale convergeait suffisait également à conclure_
  ]
]

#exercise[Exercice 17][
  On considère $c = integral_0^(+infinity) e^(-x) ln(x) dif x$.
  + Montrer l'existence de $c$.
  + Montrer $c < 0$.
  #quote(noteColor)[
    _Remarque : Une suite de cet exercice est très certainement de montrer $c = -gamma$_
  ]
]

#quote(correctionColor, title: "Question 1")[
  #indic[Domaine de continuité] Sur $RR_+^*, f : x mapsto e^(-x) ln(x)$ est continue, en revanche, la fonction diverge en $0$ et il va également falloir vérifier que la fonction est intégrable au voisinage de $+infinity$\
  #indic[Intégrabilité en $0$] Quand $x -> 0^+$, on a :
  $ sqrt(x)f(x) = 2e^(-x)sqrt(x)ln(sqrt(x)) tilde 2sqrt(x)ln(sqrt(x)) -> 0 $
  Ainsi,
  $ f(x) = limits(o)_(x->0^+)(1/sqrt(x)) $
  Donc #framed[$f$ intégrable au voisinage de $0$]\
  #indic[Intégrabilité en $+infinity$] Quand $x -> +infinity$, on a :
  $ 0 <= x^2f(x) <= x^3e^(-x) -> 0 $
  D'où :
  $ f(x) = limits(o)_(x->+infinity)(1/x^2) $
  Donc #framed[$f$ intégrable au voisinage de $+infinity$]\
  #indic[Conclusion] Dès lors, on a #framed[$f$ intégrable sur $RR_+$] donc $c$ existe
]

#quote(correctionColor, title: "Question 2")[
  #indic[Séparation autour de $1$] De par le travail fait en question 1, on sait que $f$ est intégrable sur $]0, 1]$ et sur $[1, +infinity[$, on pose donc :
  $ a = integral_0^1 f(t) dif t #h(20pt) #ntext[et] #h(20pt) b = integral_1^(+infinity) f(t) dif t $
  On note que, sur $]0, 1]$, $f$ est négative et que sur $[1, +infinity[$, elle est positive\
  Ainsi, on cherche à montrer $abs(a) > abs(b)$\
  #indic[Changement de variable] On va effectuer le changement de variable suivant dans $a$ :
  $ u = 1/t $
  Qui nous donne alors :
  $ a = integral_1^(+infinity) -e^(-1/t) t^(-2) ln(t) dif t $
  Dès lors, on a :
  $ c = a + b = integral_1^(+infinity) ln(t) (e^(-t) - frac(e^(-1/t), t^2)) dif t $
  #indic[Étude du signe] Sur $t in lr(\[1, +infinity\[),$ on pose :
  $ f(t) = 1 - frac(e^(t -1/t), t^2) $
  Alors :
  $ f'(t) = -(-2e^(t - 1/t)/t^3 + (1 + 1/t^2) e^(t - 1/t)/t^2) = -e^(t - 1/t)/t^4 (t^2 - 2t + 1) = -e^(t - 1/t)/t^4 (t - 1)^2 $
  Donc, si $t > 1, f'(t) < 0$\
  Or, en $1$, on a :
  $ f(1) = 0 $
  On en déduit alors que, sur $lr(\]1, +infinity\[)$ :
  $ #framed[$ln(t) (e^(-t) - frac(e^(-1/t), t^2)) = ln(t)e^(-t)f(t) < 0$] $
  D'où #framed[$c < 0$]
  #quote(noteColor)[
    _Remarque : On pouvait également utiliser l'inégalité $ln(x) <= x - 1$ et intégrer $e^(-x) (x - 1)$, ce qui donne alors $0$, et comme l'inégalité précédente est stricte sur un segment au moins, on a bien l'inégalité stricte_
  ]
]

#exercise[Exercice 18][
  + Soit $a, b > 0$. Montrer que : $forall (x, y) in (R_+^*)^2, integral_x^y frac(e^(-a t)-e^(-b t), t) dif t = integral_(a x)^(b x) e^(-t)/t dif t - integral_(a y)^(b y) e^(-t)/t dif t$.\
    En déduire la valeur de $integral_0^(+infinity) frac(e^(-a t) + e^(-b t), t) dif t$.
  + Pour tout $n in NN$, on pose : $f_n (t) = e^(-(n+1)t)(1 - frac(1 - e^(-t), t))$ pour $t > 0$.\
    Étudier la convergence simple des $sum f_n$.
  + Calculer $integral_0^(+infinity) f_n(t) dif t$ pour tout $n in NN$ et montrer que : $sum_(n=0)^(+infinity) integral_0^(+infinity) f_n = integral_0^(+infinity) f$ où $f$ est la somme de la série de fonctions $sum f_n$.
]

#quote(correctionColor, title: "Question 1")[
  #indic[Séparation] Par linéarité de l'intégrale :
  $ integral_x^y frac(e^(-a t) - e^(-b t), t) dif t = integral_x^y frac(e^(-a t), t) dif t - integral_x^y frac(e^(-b t), t) dif t $
  #indic[Changements de variables] On pose $u = a t$ dans la première et $u = b t$ dans la seconde :
  $ integral_x^y frac(e^(-a t) - e^(-b t), t) dif t = integral_(a x)^(a y) e^(-u)/u dif u - integral_(b x)^(b y) e^(-u)/u dif u $
  #indic[Relation de Chasles] On utilise maintenant la relation de Chasles pour obtenir les bornes souhaitées :
  $ integral_x^y frac(e^(-a t) - e^(-b t), t) dif t = integral_(a x)^(b x) e^(-u)/u dif u + integral_(b x)^(a y) e^(-u)/u dif u - integral_(a y)^(b y) e^(-u)/u dif u - integral_(b x)^(a y) e^(-u)/u dif u $
  Alors deux des intégrales se compensent et on obtient l'égalité recherchée :
  $ #framed[$integral_x^y frac(e^(-a t) - e^(-b t), t) dif t = integral_(a x)^(b x) e^(-u)/u dif u - integral_(a y)^(b y) e^(-u)/u dif u$] $
  #indic[Limite quand $x -> 0$] On a :
  $ integral_(a x)^(b x) frac(e^(-u), u) dif u = integral_(a x)^(b x) frac(e^(-u) - 1, u) dif u + integral_(a x)^(b x) 1/u dif u $
  $ = integral_(a x)^1 frac(e^(-u) - 1, u) dif u + integral_1^(b x) frac(e^(-u) - 1, u) dif u + ln(b/a) $
  $ = integral_(a x)^1 frac(e^(-u) - 1, u) dif u - integral_(b x)^1 frac(e^(-u) - 1, u) dif u + ln(b/a) $
  Or,
  $ frac(e^(-u) - 1, u) xarrow(x -> 0, position: #bottom) -1 $
  Donc $u mapsto frac(e^(-u) - 1, u)$ prolongeable en une fonction continue sur $[0, 1]$ donc intégrable sur ce même intervalle, et on a donc :
  $ integral_x^1 frac(e^(-u) - 1, u) dif u xarrow(x -> 0^+, position: #bottom) integral_0^1 frac(e^(-u) - 1, u) dif u $
  D'où la limite quand $x -> 0$ :
  $ #framed[$integral_(a x)^(b x) frac(e^(-u), u) dif u xarrow(x -> 0, position: #bottom) ln(b/a)$] $
  #indic[Limite quand $y -> +infinity$] On a montré juste au dessus :
  $ integral_0^y frac(e^(-a t) - e^(-b t), t) dif t = ln(b/a) - integral_(a y)^(b y) e^(-u)/u dif u $
  On peut alors faire tendre $y$ vers $+infinity$ dans cette égalité :
  $ integral_(a y)^(b y) e^(-u)/u dif u = integral_1^(b y) e^(-u)/u dif u - integral_1^(a y) e^(-u)/u dif u $
  Avec :
  $ u e^(-u) xarrow(u -> +infinity, position: #bottom) 0 => e^(-u)/u = o(1/u^2) $
  Donc $e^(-u)/u$ intégrable au voisinage de $+infinity$, et on a donc :
  $ integral_(a y)^(b y) e^(-u)/u dif u xarrow(y -> +infinity, position: #bottom) 0 $
  D'où la valeur de l'intégrale :
  $ #framed[$integral_0^(+infinity) frac(e^(-a t) - e^(-b t), t) dif t = ln(b/a)$] $
]

#quote(correctionColor, title: "Question 2")[
  #indic[Convergence simple] Si $t in RR_+^*$, on a :
  $ n^2f_n (t) = n^2e^(-(n+1)t)abs(1 - frac(1 - e^(-t), t)) xarrow(t -> +infinity, position: #bottom) 0  => e^(-(n+1)t)abs(1 - frac(1 - e^(-t), t)) #framed[$= o(1/n^2)$] $
  Dès lors, la série de terme général $f_n (t)$ est absolument convergente\
  #indic[Calcul de la limite] On peut alors calculer la limite :
  $ f(x) := sum_(n=0)^(+infinity) f_n (t) = sum_(n=0)^(+infinity) e^(-(n+1)t) - 1/t sum_(n=0)^(+infinity) (e^(-(n+1)t) - e^(-(n+2)t)) $
  $ = e^(-t) frac(1, 1 - e^(-t)) - 1/t (e^(-t) frac(1, 1 - e^(-t)) - e^(-2t) frac(1, 1 - e^(-t))) $
  $ = frac(1, 1 - e^(-t)) (e^(-t) - 1/t (e^(-t) - e^(-2t))) $
]

#quote(correctionColor, title: "Question 3")[
  #indic[Calcul de l'intégrale] On se donne $n in NN$, alors :
  $ integral_0^(+infinity) f_n (t) dif t = integral_0^(+infinity) e^(-(n+1)t) dif t - integral_0^(+infinity) frac(e^(-(n+1)t) - e^(-(n+2)t), t) dif t $
  $ #framed[$= 1/(n+1) + ln(frac(n+1, n+2))$] $
  #indic[Positivité des $f_n$] On sait que :
  $ forall t in RR, e^t >= t + 1 #ntext[(c'est la tangente en $0$)] $
  $ #ntext[donc] forall t in RR, e^(-t) >= 1 - t $
  $ #ntext[donc] forall t in RR_+^*, 1 - frac(1 - e^(-t), t) >= 0 $
  #indic[Théorème d'intégration] Commes les $f_n$ sont positives, on peut appliquer le théorème d'intégration terme à terme sur un intervalle, version positive :
  / *H1.*: Les $f_n$ sont continues, positives et intégrables sur $RR_+^*$ (intégrables car prolongeables par continuité en 0 et équivalentes à $e^(-(n+1)t)$ quand $t -> +infinity$)
  / *H2.*: La somme (calculée en Q2) est continue sur $RR_+^*$
  Ainsi, dans $overline(RR_+)$, on a :
  $ integral_0^(+infinity) f (t) dif t = sum_(n=0)^(+infinity) integral_0^(+infinity) f_n (t) dif t = sum_(n=0)^(+infinity) (frac(1, n+1) + ln(frac(n+1, n+2))) $
  #indic[Calcul de la somme] Si $n in NN$ :
  $ 1/(n+1) + ln(frac(n+1, n+2)) = 1/(n+1) + ln(1 - frac(1, n+2)) $
  $ = 1/(n+1) - 1/(n+2) + O(1/n^2) = O(1/n^2) $
  Donc la somme converge, donc l'égalité précédente est dans $RR_+$ :
  $ #framed[$integral_0^(+infinity) f = sum_(n=0)^(+infinity) integral_0^(+infinity) f_n$] $
]

#exercise[Exercice 19][
  + Montrer que $integral_0^1 frac(dif x, x^4 + 1) = 4 sum_(k=0)^(+infinity) frac(1, (8k+1)(8k+5)) = sqrt(2)/8(pi + ln(3 + 2sqrt(2)))$.
  + Montrer que $integral_0^(+infinity) frac(sin(t), e^t - 1) dif t = sum_(n=0)^(+infinity) 1/(n^2 + 1)$.
]

#quote(correctionColor, title: "Question 1")[
  #indic[Introduction d'une SE] Si $t in lr(\[0, 1\[)$, on a :
  $ 1/(1 + t^4) = sum_(n=0)^(+infinity) (-1)^n t^(4n) $
  Pour tout segment $lr([0, x])$ de $lr(\[0, 1\[)$, on a alors :
  $ #framed[$integral_0^x 1/(1 + t^4) dif t = sum_(n=0)^(+infinity) (-1)^n/(4n+1) x^(4n + 1)$] $
  #indic[Continuité en $1$] Par le critère de convergence des séries alternées,
  $ sum_(n=0)^(+infinity) (-1)^n/(4n + 1) #ntext[converge] $
  Ainsi, par théorème d'Abel radial :
  $ x mapsto sum_(n=0)^(+infinity) (-1)^n/(4n+1) x^(4n + 1) #ntext[continue sur] lr([0, 1]) $
  De plus, l'intégrale précédente étant une primitive d'une fonction continue par le théorème fondamental de l'analyse, elle est également continue\
  Ainsi, par unicité de la limite :
  $ #framed[$integral_0^1 1/(t^4 + 1) dif t = sum_(n=0)^(+infinity) (-1)^n/(4n + 1)$] $
  #indic[Séparation de la somme partielle] Si $N in NN$, on note :
  $ S_N = sum_(n=0)^(2N + 1) (-1)^n / (4n + 1) xarrow(N -> +infinity, position: #bottom) sum_(n=0)^(+infinity) (-1)^n/(4n + 1) $
  Alors :
  $ S_N = sum_(n=0\ n in 2ZZ)^(2N + 1) 1/(4n + 1) + sum_(n=0\ n in.not 2ZZ)^(2N + 1) (-1)/(4n + 1) = sum_(n=0)^N 1/(8n + 1) - sum_(n=0)^N 1/(8n + 5) $
  #indic[Regroupement et retour à la série] Ainsi, si $N in NN:$
  $ S_N = sum_(n=0)^N (1/(8n+1) - 1/(8n+5)) = sum_(n=0)^N 4/((8n+1)(8n+5)) #framed[$= 4sum_(n=0)^N frac(1, (8n + 1)(8n + 5))$] $
  Or, $(S_N)$ converge, et on a donc :
  $ S_N xarrow(N -> +infinity, position: #bottom) 4 sum_(n=0)^(+infinity) frac(1, (8n+1)(8n+5)) $
  Par unicité de la limite :
  $ #framed[$integral_0^1 1/(1 + t^4) dif t = sum_(n=0)^(+infinity) (-1)^n/(4n + 1) = 4 sum_(n=0)^(+infinity) frac(1, (8n+1)(8n+5))$] $
  #quote(noteColor)[
    _Remarque : Il y avait peut être moyen d'obtenir directement l'égalité avec la deuxième somme en effectuant des opérations plus astucieuses, mais je n'ai pas trouvé_
  ]
  #indic[Calcul de D.E.E.S.] On commence par factoriser le polynôme $X^4 + 1$ sur $CC[X]:$
  $ X^4 + 1 = (X - e^(i pi/4)) (X - e^(i (3pi)/4)) (X - e^(i (5pi)/4)) (X - e^(i (7pi)/4)) $
  D'où sa décomposition sur $RR[X]:$
  $ X^4 + 1 = (X^2 - 2cos(pi/4)X + 1) (X^2 - 2cos((3pi)/4)X + 1) $
  $ #framed[$= (X^2 - sqrt(2) X + 1)(X^2 + sqrt(2) X + 1)$] $
  De par le théorème de décomposition en éléments simples, il existe alors $A, B, C, D in RR$ tels que :
  $ 1/(X^4 + 1) = (A X + B)/(X^2 - sqrt(2) X + 1) + (C X + D)/(X^2 + sqrt(2) X + 1) $
  On remarque que le membre de gauche est pair, ce qui nous donne les égalités suivantes :
  $ cases(A = -C, B = D) $
  En évaluant en $0$ puis en $sqrt(2)$, on obtient respectivement :
  $ cases(B = 1/2, sqrt(2)A + B + 1/5(-sqrt(2)A + B) = 1/5) $
  D'où :
  $ B = 1/2 #ntext[et] A = (-1)/(2sqrt(2)) $
  Ainsi, en remplaçant par les valeurs :
  $ #framed[$1/(X^4 + 1) = 1/(2sqrt(2))((-X + sqrt(2))/(X^2 - sqrt(2) X + 1) + (X + sqrt(2))/(X^2 + sqrt(2) X + 1))$] $
  #indic[Séparation de l'intégrale] Dès lors, en utilisant la décomposition trouvée :
  $ integral_0^1 1/(t^4 + 1) dif t = 1/(4sqrt(2))(integral_0^1 frac(2t + 2sqrt(2), t^2 + sqrt(2)t + 1) dif t - integral_0^1 frac(2t - 2sqrt(2), t^2 - sqrt(2)t + 1) dif t) $
  #indic[Regroupement des intégrales] On peut alors remarquer que, si on effectue le changement de variable :
  $ u = -t $
  la deuxième intégrale devient :
  $ integral_0^1 frac(2t - 2sqrt(2), t^2 - sqrt(2)t + 1) dif t = integral_(-1)^0 frac(-2t - 2sqrt(2), t^2 + sqrt(2)t + 1) dif t $
  Donc, on peut regrouper les deux intégrales par Chasles :
  $ #framed[$integral_0^1 1/(t^4 + 1) dif t = 1/(4sqrt(2)) integral_(-1)^1 frac(2t + 2sqrt(2), t^2 + sqrt(2)t + 1) dif t$] $
  #indic[Calcul de l'intégrale] C'est une forme classique, le but est de faire apparaître du $u'/u$ qui va se primitiver en $ln(u)$ ainsi que du $u'/(u^2 + 1)$ qui va se primitiver en $arctan(u)$ par un "théorème belge" :
  $ integral_(-1)^1 frac(2t + 2sqrt(2), t^2 + sqrt(2)t + 1) dif t = integral_(-1)^1 frac(2t + sqrt(2), t^2 + sqrt(2)t + 1) dif t + integral_(-1)^1 frac(sqrt(2), t^2 + sqrt(2)t + 1) dif t $
  $ = [ln(t^2 + sqrt(2)t + 1)]_(-1)^1 + integral_(-1)^1 frac(sqrt(2), t^2 + sqrt(2)t + 1) dif t $
  $ = ln(frac(2 + sqrt(2), 2 - sqrt(2))) + integral_(-1)^1 frac(sqrt(2), (t + sqrt(2)/2)^2 + 1/2) dif t $
  $ = ln(frac(2 + sqrt(2), 2 - sqrt(2))) + 2 integral_(-1)^1 frac(sqrt(2), (sqrt(2)t + 1)^2 + 1) dif t $
  $ = ln(frac(2 + sqrt(2), 2 - sqrt(2))) + 2 [arctan(sqrt(2)t + 1)]_(-1)^1 $
  $ #framed[$= ln(frac(2 + sqrt(2), 2 - sqrt(2))) + 2(arctan(sqrt(2) + 1) - arctan(1 - sqrt(2)))$] $
  #indic[Conclusion] En reprenant donc tous les résultats obtenus jusqu'à présent, on a :
  $ integral_0^1 frac(1, t^4 + 1) dif t = 4 sum_(n=0)^(+infinity) frac(1, (8n+1)(8n+5)) $
  $ = 1/(4sqrt(2)) (ln(frac(2 + sqrt(2), 2 - sqrt(2))) + 2(arctan(sqrt(2) + 1) - arctan(1 - sqrt(2)))) $
  $ = sqrt(2)/8 (ln(frac((2+sqrt(2))^2, 2)) + 2(pi/2 - arctan(1/(sqrt(2) + 1)) + arctan(sqrt(2) - 1))) $
  $ = sqrt(2)/8 (ln((sqrt(2)+1)^2) + 2(pi/2 - arctan(sqrt(2) - 1) + arctan(sqrt(2) - 1))) $
  $ #framed[$= sqrt(2)/8 (ln(3 + 2sqrt(2)) + pi)$] $
  #quote(noteColor)[
    _Remarque : Cette méthode est excessivement longue, il existe très probablement des manières plus astucieuses de faire ce calcul_
  ]
]

#quote(correctionColor, title: "Question 2")[
  #indic[Intégrabilité sur $RR_+$] Commençons par montrer l'intégrabilité de la fonction :
  $ f : t mapsto sin(t)/(e^t - 1) #ntext[(qu'on prolonge par $1$ en $0$) continue sur] RR_+ $
  Et, de plus :
  $ abs(sin(t)/(e^t - 1)) <= 1/(e^t - 1) tilde e^(-t) #ntext[qui est intégrable au voisinage de] +infinity $
  On en déduit donc que #framed[$f$ est intégrable sur $RR_+$]\
  #indic[Introduction d'une série entière] Si $t in RR_+^*:$
  $ sin(t)/(e^t-1) = e^(-t)sin(t) 1/(1-e^(-t)) $
  Et, si $t in RR_+^*, e^(-t) in lr(\[0, 1\[):$
  $ 1/(1 - e^(-t)) = sum_(n=0)^(+infinity) e^(-t n) $
  D'où :
  $ #framed[$e^(-t)sin(t)1/(1 - e^(-t)) = sum_(n=0)^(+infinity) sin(t)e^(-(n+1)t)$] $
  #indic[Séparation en somme partielle et reste] On se donne $n in NN$, et on pose alors :
  $ S_n : t mapsto sum_(k=0)^n sin(t)e^(-(k+1)t) #h(30pt) R_n : t mapsto sum_(k=n+1)^(+infinity) sin(t)e^(-(k+1)t) $
  $ f_n : t mapsto sin(t)e^(-(n+1)t) #ntext[qui est continue et intégrable sur] RR_+^* $
  On a alors :
  $ forall n in NN, integral_0^(+infinity) f(t) dif t = integral_0^(+infinity) S_n (t) + R_n (t) dif t $
  Or $f$ intégrable et $S_n$ également, donc $R_n$ l'est et :
  $ integral_0^(+infinity) f(t) dif t = integral_0^(+infinity) S_n (t) dif t + integral_0^(+infinity) R_n (t) dif t $
  $ = sum_(k=0)^n integral_0^(+infinity) f_k (t) dif t + integral_0^(+infinity) R_n (t) dif t $
  #indic[Théorème de convergence dominée] On va appliquer le théorème de convergence dominée pour montrer que l'intégrale du reste tend vers $0$ quand $n$ tend vers $+infinity$, en effet :
  / *H1.*: Les $R_n = S - S_n$ sont continues sur $RR_+^*$
  / *H2.*: $sum f_n$ converge donc $R_n -> 0$ simplement qui est évidemment continue sur $RR_+^*$
  / *H3.*: Si $n in NN$, si $t in RR_+^*, abs(R_n (t)) <= sum_(k=n+1)^(+infinity) t e^(-(k+1)t) <= sum_(k=0)^(+infinity) t e^(-(k+1)t) = frac(t e^(-t), 1 - e^(-t))$\
    Or $frac(t e^(-t), 1 - e^(-t)) limits(tilde)_(t -> +infinity) t e^(-t)$ et $frac(t e^(-t), 1 - e^(-t)) limits(tilde)_(t -> 0^+) 1$ donc $phi : t mapsto frac(t e^(-t), 1 - e^(-t))$ est une dominatrice intégrable sur $RR_+^*$
  Ainsi, on obtient que :
  $ #framed[$integral_0^(+infinity) R_n (t) dif t xarrow(n -> +infinity, position: #bottom) integral_0^(+infinity) 0 dif t = 0$] $
  #indic[Permutation série/intégrale] Ainsi, en reprenant la décomposition faite précédemment :
  $ sum_(k=0)^n integral_0^(+infinity) f_k (t) dif t = integral_0^(+infinity) f(t) dif t - integral_0^(+infinity) R_n (t) dif t xarrow(n -> +infinity, position: #bottom) integral_0^(+infinity) f(t) dif t $
  D'où :
  $ (i) #h(8pt)#framed[$sum_(n=0)^(+infinity) integral_0^(+infinity) f_n (t) dif t = integral_0^(+infinity) f(t) dif t$] $
  #quote(noteColor)[
    _Remarque : Le théorème d'intégration terme à terme ne s'appliquait pas ici car $sum integral abs(f_n)$ ne converge pas car est les intégrales sont en $O(1/n)$_
  ]
  #indic[Calcul de l'intégrale] Pour calculer l'intégrale, on a envie de passer en complexes et de prendre la partie imaginaire, mais cette opération n'est pas nécessairement valide sur les intégrales impropres, on va donc plutôt passer par les intégrales partielles\
  Pour cela, on se donne $A > 0$, et on a alors :
  $ integral_0^A f_n (t) dif t = imag(integral_0^A e^((i - (n+1))t) dif t) = imag(1/(- (n+1) + i) [e^((i - (n+1))t)]_0^A) $
  $ = (-1)/((n+1)^2 + 1) imag((n + 1 + i) [e^((i - (n+1))t)]_0^A) $
  $ = 1/((n+1)^2 + 1) - 1/((n+1)^2 + 1) imag((n + 1 + i) e^(i A - (n+1)A)) $
  $ = 1/((n+1)^2 + 1) + limits(o(1))_(A -> +infinity) $
  Donc, en faisant tendre $A$ vers $+infinity$ :
  $ (i i) #h(8pt) #framed[$integral_0^(+infinity) f_n (t) dif t = 1/((n+1)^2 + 1)$] $
  #indic[Conclusion] En réutilisant les égalités $(i)$ et $(i i)$, on a :
  $ #framed[$integral_0^(+infinity) sin(t)/(e^t - 1) dif t = sum_(n=0)^(+infinity) 1/((n+1)^2 + 1) = sum_(n=1)^(+infinity) 1/(n^2 + 1)$] $
  #quote(noteColor)[
    _Remarque : L'énoncé contient une erreur, la somme commence bien à 1 et non à 0, le résultat a été vérifié numériquement_
  ]
]

#exercise[Exercice 20][
  On pose $I = integral_0^(+infinity) x sin(x^3 + x) dif x$.
  + Montrer, à l'aide d'une intégration par parties, qu'il s'agit d'une intégrale convergente.
  + A l'aide du changement de variable $u = x^3 + x$, montrer que cette intégrale n'est pas absolument convergente.
]

#quote(correctionColor, title: "Question 1")[
  #indic[Intégration par partie] Sous réserve de convergence, on a :
  $ integral_0^(+infinity) x sin(x^3 + x) dif x = integral_0^(+infinity) frac(x, 3x^2 + 1) (3x^2 + 1)sin(x^3 + x) dif x $
  $ = [frac(-x, 3x^2 + 1) cos(x^3 + x)]_0^(+infinity) + integral_0^(+infinity) (frac(1, 3x^2 + 1) + frac(-6x, (3x^2 + 1)^2)) cos(x^3 + x) dif x $
  $ = #framed[$integral_0^(+infinity) frac(-3x^2 + 1, (3x^2 + 1)^2) cos(x^3 + x) dif x$] $
  #indic[Majoration de la quantité] Si $x >= 1,$ on peut majorer la quantité en valeur absolue par :
  $ abs(frac(-3x^2 + 1, (3x^2 + 1)^2) cos(x^3 + x)) <= frac(3x^2 - 1, (3x^2 + 1)^2) limits(~)_(x -> +infinity) o(1/(3x^2)) $
  La nouvelle quantité intégrée est continue sur $RR_+$ et intégrable au voisinage de $+infinity$, on en déduit donc que l'intégrale d'origine converge
]

#quote(correctionColor, title: "Question 2")[
  #indic[Changement de variable] On pose $phi : x mapsto x^3 + x$\
  Alors, $phi$ est une bijection $C^1$ strictement croissante de $RR_+$ dans $RR_+$\
  D'après le théorème du changement de variable, on a :
  $ #framed[$integral_0^(+infinity) x sin(x^3 + x) dif x = integral_0^(+infinity) phi^(-1)(u) sin(u) (phi^(-1))' (u) dif u$] $
  #indic[Équivalent] Si $u in RR_+$, $phi^(-1)(u) limits(tilde)_(u -> +infinity) root(3, u)$ et $phi' : x mapsto 3x^2 + 1$ donc :
  $ (phi^(-1))'(u) = 1/(3(phi^(-1)(u))^2 + 1) limits(tilde)_(u -> +infinity) 1/3 u^(-2/3) $
  Ainsi :
  $ #framed[$abs(phi^(-1)(u) sin(u) (phi^(-1))' (u)) limits(tilde)_(u -> +infinity) 1/(3root(3, u)) abs(sin(u))$] $
  #indic[Minoration et divergence] Si $n in NN^*$, pour tout $u in intv(n pi, (n+1) pi)$,
  $ 1/(3root(3, u)) abs(sin(u)) >= 1/(3root(3, n pi)) abs(sin(u)) $
  Donc, si $N in NN^*$,
  $ integral_pi^(N pi) 1/(3root(3, u)) abs(sin(u)) dif u = sum_(n=1)^(N-1) integral_(n pi)^((n+1)pi) 1/(3root(3, u)) abs(sin(u)) dif u $
  $ >= sum_(n=1)^(N-1) integral_(n pi)^((n+1)pi) 1/(3root(3, n pi)) abs(sin(u)) dif u = 1/(3root(3, pi)) integral_0^pi sin(u) dif u dot sum_(n=1)^(N-1) 1/root(3, n) $
  $ 2/(3root(3, pi)) sum_(n=1)^(N-1) 1/root(3, n) xarrow(N -> +infinity, position: #bottom) +infinity $
  Ainsi :
  $ #framed[$integral_pi^(+infinity) 1/(3root(3, u)) abs(sin(u)) dif u$ diverge] $
  #indic[Conclusion] On a donc montré que $1/(3root(3, u)) abs(sin(u))$ n'était pas intégrable au voisinage de $+infinity,$ et on en déduit donc, de par l'équivalent, que :
  $ #framed[$abs(phi^(-1)(u) sin(u) (phi^(-1))' (u))$ pas intégrable au voisinagenage de $+infinity$] $
  Ainsi :
  $ integral_0^(+infinity) phi^(-1)(u) sin(u) (phi^(-1))(u) dif u "ne converge pas absolument" $
  Or, le théorème du changement de variable stipule que la première intégrale est intégrable si et seulement si la deuxième l'est, ainsi :
  $ #framed[$integral_0^(+infinity) x sin(x^3 + x) dif x$ ne converge pas absolument] $
]

#exercise[Exercice 21][
  + Montrer qu'il existe un réel $gamma$ tel que $sum_(k=0)^n 1/k = ln(n) + gamma + o(1)$ quand $n -> +infinity$.
  + Montrer que $integral_0^(+infinity) frac(e^(-a x) - e^(-b x), x) dif x = ln(b) - ln(a)$ pour tous réels $a > 0$ et $b > 0$.
  + Montrer l'existence de $I = integral_0^1 (1/t - 1/ln(1+t)) dif t$ puis l'égalité
    $ I = integral_0^(+infinity) e^(-u) (1/u - 1/(1 - e^(-u))) dif u $
  + Montrer que $I = sum_(n=1)^(+infinity) integral_0^(+infinity) (frac(e^(-n u) - e^(-(n+1)u), u) - e^(-n u)) dif u$.
  + En déduire que $I = -gamma$.
  #quote(noteColor)[
    _Remarque : Il y a une erreur dans les bornes de $I$ à la question 3, c'est une intégrale sur $lr(\]-1, 0\[)$ plutôt que sur $lr(]0, 1])$, on s'en rend compte simplement en effectuant le changement de variable demandé car on ne trouve pas les bonnes bornes du tout, et en vérifiant numériquement, $I$ telle quelle ne vaut effectivement pas $-gamma$_
  ]
]

#quote(correctionColor, title: "Question 1")[
  #indic[Comparaison série/intégrale] On pose $f : t mapsto 1/t$\
  Alors, sur $RR_+^*,$ $f$ est décroissante, donc, si $n in NN^*$ :
  $ 1/n = f(n) >= integral_n^(n+1) f(t) dif t >= f(n+1) = 1/(n+1) $
  On en déduit que, pout tout $n in NN^*$ :
  $ 1 + integral_1^n 1/t dif t >= sum_(k=1)^n 1/k >= integral_1^(n+1) 1/t dif t $
  $ 1 + ln(n) >= #math.underbrace[$sum_(k=0)^n 1/k$][$:= H_n$] >= ln(n+1) $
  D'où :
  $ 1 >= H_n - ln(n) >= ln((n+1)/n) xarrow(n -> +infinity, position: #bottom) 0 $
  #indic[Monotonie] Si $n in NN^*$, on pose $u_n = H_n - ln(n)$, alors :
  $ u_(n+1) - u_n = 1/(n+1) - ln((n+1)/n) = 1/(n+1) - integral_n^(n+1) 1/t dif t <= 0 $
  Ainsi, $(u_n)$ décroissante, et minorée par 0 donc converge vers $gamma in [0, 1]$\
  #indic[Conclusion] On a donc montré :
  $ H_n - ln(n) = gamma + o(1) $
  D'où :
  $ #framed[$H_n = sum_(k=1)^n 1/k = ln(n) + gamma + o(1)$] $
]

#quote(correctionColor, title: "Question 2")[
  #indic[Intégrabilité] La fonction $f : t mapsto frac(e^(-a t) - e^(-b t), t)$ est :
  - Continue sur $RR_+^*$
  - Prolongeable par continuité en $0$ car $f(t) limits(tilde)_(t -> 0^+) b - a$
  - Intégrable au voisinage de $+infinity$ car $f(t) = limits(o(1/t^2))_(t -> +infinity)$
  $=> f$ est intégrable sur $RR_+^*$\
  #indic[Séparation] On peut alors écrire :
  $ integral_0^(+infinity) f(t) dif t = integral_0^1 f(t) dif t + integral_1^(+infinity) f(t) dif t $
  #indic[Calcul du morceau en l'infini] On commence par calculer l'intégrale de droite :
  $ integral_1^(+infinity) frac(e^(-a t) - e^(-b t), t) dif t = integral_1^(+infinity) e^(- a t)/t dif t - integral_1^(+infinity) e^(-b t)/t dif t $
  $ = integral_a^(+infinity) e^(-t)/t dif t - integral_b^(+infinity) e^(-t)/t dif t = integral_a^b e^(-t)/t dif t $
  #indic[Calcul du morceau en 0] On calcul désormais l'intégrale de gauche :
  $ integral_0^1 frac(e^(-a t) - e^(-b t), t) dif t = integral_0^1 frac(e^(-a t) - 1, t) dif t - integral_0^1 frac(e^(-b t) - 1, t) dif t $
  $ = integral_0^a frac(e^(-t) - 1, t) dif t - integral_0^b frac(e^(-t) - 1, t) dif t $
  $ = - integral_a^b frac(e^(-t) - 1, t) dif t = - integral_a^b e^(-t)/t dif t + integral_a^b 1/t dif t $
  #indic[Conclusion] En ajoutant les deux résultats :
  $ #framed[$integral_0^(+infinity) frac(e^(-a t) - e^(-b t), t) dif t = integral_a^b 1/t dif t = ln(b/a)$] $
]

#quote(correctionColor, title: "Question 3")[
  #indic[Intégrabilité] Soit $t in lr(\]-1, 0\[)$, quand $t -> 0^-$, on a :
  $ 1/t - 1/ln(1 + t) = frac(ln(1+t) - t, t ln(1+t)) $
  $ = frac(t + O(t^2) - t, t^2 + O(t^3)) $
  $ = O(1)/(1 + O(t)) = O(1) $
  De plus, quand $t -> -1^+$, on a :
  $ 1/t - 1/ln(1+t) tilde 1 $
  Ainsi, $f : t mapsto 1/t - 1/ln(1+t)$ est continue sur $lr(\]-1, 0\[)$, prolongeable en 0 et en -1, donc intégrable sur $lr(\]-1, 0\[)$, d'où l'existence de :
  $ #framed[$I = integral_(-1)^0 (1/t - 1/ln(1+t)) dif t in RR$] $
  #indic[Changement de variable] On pose :
  $ t = e^(-u) - 1 $
  avec $t -> e^(-t) - 1$ qui est une bijection $C^1$ strictement décroissante de $RR_+^*$ dans $lr(\]-1, 0\[)$, donc :
  $ #framed[$integral_(-1)^0 (1/t - 1/ln(1+t)) dif t = integral_0^(+infinity) e^(-u) (1/u - 1/(1 - e^(-u))) dif u$] $
]

#quote(correctionColor, title: "Question 4")[
  #indic[Introduction d'une série] Soit $u in RR_+^*,$
  $ e^(-u) (1/u - frac(1, 1 - e^(-u))) = e^(-u) (frac(1 - e^(-u), u) - 1) frac(1, 1 - e^(-u)) $
  $ = e^(-u) (frac(1 - e^(-u), u) - 1) sum_(n=0)^(+infinity) e^(-n u) $
  $ = (frac(1 - e^(-u), u) - 1) sum_(n=1)^(+infinity) e^(-n u) $
  $ = sum_(n=1)^(+infinity) (frac(e^(-n u) - e^(-(n+1) u), u) - e^(-n u)) $
  Donc :
  $ #framed[$I = integral_0^(+infinity) sum_(n=1)^(+infinity) (frac(e^(-n u) - e^(-(n+1) u), u) - e^(-n u)) dif u$] $
  #indic[Positivité des fonctions de la somme] Si $n in NN^*$, on pose :
  $ f_n : u mapsto frac(e^(-n u) - e^(-(n+1) u), u) - e^(-n u) = e^(-n u) (frac(1 - e^(-u), u) - 1) $
  Or, si $u in RR_+^*$ :
  $ e^(-u) >= 1 - u => 1 - e^(-u) <= u => frac(1 - e^(-u), u) <= 1 => frac(1 - e^(-u), u) - 1 <= 0 $
  #indic[Théorème d'intégration] Quitte à appliquer le théorème d'intégration terme à terme version positive sur $-I$, on a :
  / *H1.*: Les $f_n$ sont continues, négatives et intégrables sur $RR_+^*$
  / *H2.*: $f = sum f_n$ est continue sur $RR_+^*$
  $=>$ Dans $overline(RR_-)$, on obtient l'égalité suivante :
  $ #framed[$I = integral_0^(+infinity) f = sum_(n=1)^(+infinity) integral_0^(+infinity) (frac(e^(-n u) - e^(-(n+1) u), u) - e^(-n u)) dif u$] $
  #quote(noteColor)[
    _Remarque : On a cette égalité dans $RR_-$ directement puisque $I$ existe_
  ]
]

#quote(correctionColor, title: "Question 5")[
  #indic[Calcul de l'intégrale] Soit $n in NN^*,$
  $ integral_0^(+infinity) frac(e^(-n u) - e^(-(n+1) u), u) - e^(-n u) dif u = integral_0^(+infinity) frac(e^(-n u) - e^(-(n+1) u), u) dif u - integral_0^(+infinity) e^(-n u) dif u $
  $ = ln(frac(n+1, n)) - 1/n $
  #indic[Somme partielle] Si $n in NN^*$, on a que :
  $ sum_(k=1)^n (ln(frac(k+1, k)) - 1/k) = sum_(k=1)^n ln(frac(k+1, k)) - sum_(k=1)^n 1/k $
  $ = ln(product_(k=1)^n frac(k+1, k)) - H_n $
  $ = ln(n+1) - H_n $
  $ = -(H_(n+1) - ln(n+1)) + 1/(n+1) xarrow(n -> +infinity, position: #bottom) -gamma $
  Ainsi :
  $ #framed[$I = sum_(n=1)^(+infinity) (ln(frac(n+1, n)) - 1/n) = -gamma$] $
]

#exercise[Exercice 22][
  + Soient $(p, q) in (NN^*)^2$ et $f in C^0([0, p/q], RR)$. Pour $n in NN^*$, on pose : $P_n = frac(X^n (p - q X)^n, n!)$. Montrer que :
    $integral_0^(p/q) P_n (t)f(t) dif t xarrow(n -> +infinity, position: #bottom) 0$.
  + Montrer que $pi$ est irrationnel.
]

#quote(correctionColor, title: "Question 1")[
  #indic[Limite uniforme de $P_n$] Si $n in NN^*$, on a :
  $ norm(P_n)_infinity = P_n (p/(2q)) = (p^2/(4q))^n/n! xarrow(n -> infinity, position: #bottom) 0 $
  Donc $(P_n)$ tend vers $0$ uniformément\
  #indic[Passage au produit] Comme $f$ est continue sur un segment, elle est bornée, et donc :
  $ norm(P_n (t)f(t))_infinity <= norm(f)_infinity norm(P_n(t))_infinity xarrow(n -> +infinity, position: #bottom) 0 $
  Ainsi, $(P_n f)$ tend vers $0$ uniformément\
  #indic[Théorème d'intégration] Les $P_n f$ sont continues, et converge uniformément vers $0$, donc, par théorème d'intégration sur les suites de fonctions :
  $ #framed[$integral_0^(p/q) P_n (t)f(t) dif t xarrow(n -> +infinity, position: #bottom) integral_0^(p/q) 0 dif t = 0$] $
]

#quote(correctionColor, title: "Question 2")[
  #indic[Raisonnement par l'absurde] On suppose, par l'absurde, que $pi$ est rationnel, et on se donne alors :
  $ p, q in NN^* #ntext[tels que] pi = p/q $
  #indic[Limite de l'intégrale] En utilisant le résultat de la question précédente, en reprenant les mêmes notations et en prenant $f = sin$, on obtient :
  $ #framed[$integral_0^pi P_n (t)sin(t) dif t xarrow(n -> +infinity, position: #bottom) 0$] $
  #indic[Intégrations par partie] Si $n in NN^*$, on va procéder à des intégrations par parties sur l'intégrale afin de la calculer explicitement :
  $ integral_0^pi P_n (t)sin(t) dif t = [-P_n (t)cos(t)]_0^pi + integral_0^pi P_n '(t)cos(t) dif t $
  $ = P_n (pi) + P_n (0) + [P_n (t)sin(t)]_0^pi - integral_0^pi P_n ''(t)sin(t) dif t $
  $ = P_n (pi) + P_n (0) - (P_n ''(pi) + P_n ''(0)) + dots + (-1)^n (P_n^((2n)) (pi) + P_n^((2n)) (0)) $
  $ #framed[$= sum_(k=0)^n (-1)^k (P_n^((2k)) (pi) + P_n^((2k)) (0))$] $
  #indic[Calcul des dérivées $k$-ièmes] Soit $k in intv(1, n)$, on a :
  $ P_n^((2k)) = 1/n! sum_(i=0)^(2k) binom(2k ,i) (X^n)^((i)) ((p - q X)^n)^((2k - i)) $
  $ = 1/n! sum_(i=0\ 2k - n <= i <= n)^(2k) binom(2k, i) n!/(n - i)!X^(n-i) (-q)^(2k-i) n!/(n-2k+i)! (p - q X)^(n - 2k + i) $
  Ainsi, en évaluant en $pi = p/q$ et en $0$, on obtient :
  $ #framed[$dot P_n^((2k))(0) = cases(0 "si" 2k < n, binom(2k, n) (-q)^(2k - n) n!/(2n-2k)! p^(2n - 2k) "sinon") in ZZ$] $
  $ dot P_n^((2k))(pi) = 1/n! sum_(i=0\ 2k - n <= i <= n)^(2k) binom(2k, i) n!/(n - i)!(p/q)^(n-i) (-q)^(2k-i) n!/(n-2k+i)! 0^(n - 2k + i) $
  $ = cases(0 "si" 2k < n, binom(2k, 2k - n) (p/q)^(2n - 2k) (-q)^(n) n!/(2n - 2k)! "sinon" ) $
  $ #framed[$= cases(0 "si" 2k < n, binom(2k, n) (-q)^(2k-n) n!/(2n - 2k)! p^(2n - 2k) "sinon" ) in ZZ$] $
  #quote(noteColor)[
    _Remarque : On peut aussi constater que $n! P_n$ est à coefficients entiers et que $0$ étant racine de multiplicité $n$, il est racine des $n$ premières dérivées, ainsi les dérivées $n$-ièmes évaluées en $0$ sont toujours des entiers, et comme on a $P_n (x) = P_n (pi - x)$, il en est de même pour l'évaluation en $pi$_
  ]
  #indic[Absurdité] Dès lors, la somme précédente est en fait une somme d'entiers, donc :
  $ #framed[$integral_0^(pi) P_n (t)sin(t) dif t in ZZ$] $
  Ainsi, on a une suite d'entiers qui tend vers $0$, donc elle est stationnaire\
  En particulier, il existe $n in NN^*$ tel que :
  $ #framed[$integral_0^(pi) P_n (t)sin(t) dif t = 0$] $
  Or, $P_n sin$ strictement positive sur $lr(\]0, pi\[)$, donc d'intégrale sur $[0, pi]$ strictement positive, ce qui est donc contradictoire ! On en déduit que :
  $ #framed[$pi$ est irrationnel] $
]