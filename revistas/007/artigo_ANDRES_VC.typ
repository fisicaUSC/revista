#import("/estilo.typ"): *

#show: Artigo.with(
    titulo  : [Vantaxes do formalismo Hamiltoniano],
    autoria : "Andrés Valdivia Cano",
    tema    : "Física Cuántica"
)

#show: columns

== Introdución

Seguro que a moitos vos ensinaron o formalismo Hamiltoniano como unha forma
máis de resolver o oscilador harmónico, e en parte éo, pero na física teórica
ten máis interese que simplemente dicir que cambias de variables ou que as
ecuacións do movemento che quedan en menores ordes de derivación.

De feito, non é certo que a diferenza entre o formalismo Hamiltoniano e o
Lagrangiano sexa que o Hamiltoniano depende de $q$ e $p$. No Lagrangiano
$dot(q)$ é tan independente sen condicións iniciais como $p$, e unha vez dadas
as condicións iniciais, $p$ non pode tomar máis valores que $dot(q)$. Por outra
banda, no formalismo de Lagrange sempre podes converter as ecuacións
diferenciais de orde 2 en ecuacións de orde 1 mediante un cambio de variable.
As vantaxes do formalismo Hamiltoniano residen na estrutura matemática, chamada
_estrutura simpléctica_ que vai darnos unha visión moi clara das simetrías dos
sistemas e nos permitirá atopar aspectos destes que non veriamos con tanta
facilidade noutros formalismos.

== Preliminares cara á estrutura simpléctica

Antes de introducir toda a estrutura simpléctica vexamos unhas definicións:

Chamémoslle $M$ ao noso espazo de fases, onde $z=(q,p)$ é un punto deste espazo
e as súas velocidades serán vectores do espazo tanxente $T_z M$.

Consideremos un punto $z =(q_(0),p_(0))$ e unha curva parametrizada
$gamma(epsilon)$ tal que $gamma(0) = z$. Ao derivar respecto do seu parámetro
obtés a rapidez de cambio

$ v = lr(frac(d gamma, d epsilon) bar.v)_(epsilon = 0) in T_(z)M. $

Fixémonos en que $v d q$ é a variación de $v$ na coordenada $q$, é dicir, a súa
proxección no eixe $q$. Do mesmo xeito sucede con $p$. Podemos ver $d q$ e $d
p$ como aplicacións sobre os vectores de $T_(z)M$ que devolven as súas
proxeccións:

$
    d q_(z)(v) & = v_(q), \
    d p_(z)(v) & = v_(p), \
    v  = v_(q) &
        frac(partial, partial q)
        +
        v_(p) frac(partial, partial p)
$

Así, temos que os $frac(partial, partial q), frac(partial, partial p)$ son unha
base e os $d q$, $d p$ forman a súa base dual.

Por outra banda, sabemos que un campo vectorial $X$, asigna a cada punto do
espazo un vector $X(z) in T_(z)M$ tal que

$
    X(z) = lr(frac(d Phi_(epsilon), d epsilon) bar.v)_(epsilon = 0).
$

Por último, unha _forma diferencial de grao n_ é unha aplicación que recibe $n$
vectores tanxentes e devolve un escalar, é lineal en cada termo e
antisimétrica. Por exemplo $d q$ e $d p$ son formas diferenciais de grao 1.

== Primeira pincelada á estrutura simpléctica

A _forma simpléctica_ dálle a estrutura simpléctica ao espazo no que está. É
unha forma diferencial de grao 2:

$
    omega_(z)(u,v) = u_(q) v_(p) - u_(p) v_(q).
$

Calquera que vise un pouco de Mecánica III ou Cuántica xa estará pensando en
corchetes de Poisson ou en conmutadores.

Como vemos, a _forma simpléctica_ estanos devolvendo a área do paralelogramo
formado polos vectores $u$ e $v$.

Que maxia fai esta forma diferencial para ter nome propio? Pois vexamos, se
tomamos unha función calquera do espazo de fases $G(q,p)$, o seu diferencial $d
G$ será unha forma diferencial de grao 1. Fíxate en que se pode escribir na
base $(d q,d p)$ e deste xeito aplicala a un vector $v$:

$
    d G_(z)(v)
    =
    frac(partial G, partial q) d q_(z)(v)
    +
    frac(partial G, partial p) d p_(z)(v).
$

Entón, a _forma simpléctica_ asocia a cada función $G(q,p)$ do espazo de fases
un campo vectorial da seguinte maneira:

$
    omega_(z)(X_(G)(z),v) = d G_(z)(v)
$

para todo vector $v$. Claro, se $X_(G) =(A,B)$ entón

$
    A = frac(partial G, partial p)
    quad "e" quad
    B = - frac(partial G, partial q).
$

Temos o _campo Hamiltoniano_ de $G$. Para obter as curvas que segue o campo

$
    X(z(epsilon)) = frac(d z(epsilon), d epsilon); wide z(0) = z.
$ <ec:curva-campo>

Nótese que se fixésemos $G=H$ e $epsilon = t$ obtemos as ecuacións de Hamilton.

Vexamos un exemplo sinxelo: Sexa $G = p$, resolvendo o visto anteriormente
chégase a $X_(G) =(1,0)$ e quédannos as ecuacións

$
    frac(d q, d epsilon)= 1
    quad "e" quad
    frac(d p, d epsilon)= 0.
$

$
    q = q_(0) + epsilon ; wide p = p_(0).
$

É dicir, variando o parámetro $epsilon$ movemos a partícula, outorgamoslle un
momento $p$.

Se quixésemos (e queremos) calcular canto cambia outra función do espazo de
fases cando variamos $epsilon$, aplicamos a regra da cadea

$
    frac(d F, d epsilon)
    =
    frac(partial F, partial q)
    frac(partial q, partial epsilon)
    +
    frac(partial F, partial p)
    frac(partial p, partial epsilon).
$

Identificando coa ecuación @ec:curva-campo e usando

$
    A = frac(partial G, partial p)
    quad "e" quad
    B = - frac(partial G, partial q),
$

chegamos a que

$
    frac(partial q, partial epsilon) = frac(partial G, partial p), quad
    frac(partial p, partial epsilon) = - frac(partial G, partial q),
$

$
    frac(d F, d epsilon)
    =
    frac(partial F, partial q)
    frac(partial G, partial p)
    -
    frac(partial F, partial p)
    frac(partial G, partial q) = {F,G}.
$

Isto dá moitos resultados interesantes. Se

$
    {G,H} = 0, #[entón] frac(d G, d t) = 0
$

e $G$ é unha cantidade conservada. Ademais, se

$
    {G,H} = 0 #[entón] {H,G} = 0 "e" frac(d H, d epsilon) = 0.
$

Deste xeito obtemos a lei de simetría.

As transformacións xeradas polo campo $X_(G)$ conservan a forma simpléctica e
chámanse _transformacións canónicas_. Aquí convén distinguir os dous
parámetros: $t$ describe a evolución temporal xerada por $H$, mentres que
$epsilon$ describe a transformación xerada por $G$. A relación funciona nos
dous sentidos: $G$ permanece constante ao avanzar no tempo e $H$ permanece
constante ao aplicar a transformación de simetría._O Hamiltoniano é invariante
baixo a variación do parámetro asociado ao campo Hamiltoniano asociado á
función que se conserva no tempo_.

Este resultado ten nome: é a versión hamiltoniana do _teorema de Noether_, que
relaciona as simetrías continuas da acción coas cantidades conservadas. A
estrutura que acabamos de construír permite entender esta relación desde outro
punto de vista.

Recuperemos o exemplo $G = p$. Vimos que o seu campo despraza a posición
mantendo o momento constante: $p$ é o xerador das traslacións espaciais. Se o
Hamiltoniano non depende de $q$, estas traslacións non cambian o seu valor.
Entón,

$
    {H,p}
    =
    frac(partial H, partial q)
    =
    0 quad arrow.r.double.long quad frac(d p, d t)
    =
    0.
$

Acabamos de relacionar a invariancia baixo traslacións coa conservación do
momento lineal. A mesma función $p$ describe unha cantidade conservada durante
o movemento e permite construír a simetría correspondente.

Esta idea esténdese a outros exemplos coñecidos: a compoñente do momento
angular nun eixe xera as rotacións arredor dese eixe e consérvase cando estas
son unha simetría. O propio Hamiltoniano xera a evolución temporal e, se non
depende explicitamente do tempo, tamén se conserva.

Así, a estrutura simpléctica reúne nunha mesma construción dúas preguntas
físicas: que transformacións deixan invariante o sistema e que cantidades
permanecen constantes durante a súa evolución.

== Importancia da área

A área que aparece na forma simpléctica ten máis importancia da que podería
parecer. Para comezar, é unha área _orientada_: se intercambiamos a orde dos
vectores, o paralelogramo segue sendo o mesmo, pero cambia o signo,

$
    omega_(z)(u,v)= - omega_(z)(v,u).
$

A forma recorda tanto o tamaño como a orientación. Ademais, estamos no espazo
de fases: as unidades desta área son posición por momento, é dicir, unidades de
acción.

A clave é que as transformacións canónicas preservan esta área orientada. Poden
cambiar as formas, as distancias e os ángulos. Por exemplo, a transformación

$
    (q,p)arrow.r.long.bar(2 q, p/2)
$

duplica o ancho dun rectángulo na dirección de $q$ e reduce á metade a súa
altura na dirección de $p$. A área permanece igual. En cambio, a reflexión
$p |-> - p$ mantén o tamaño do rectángulo, pero inverte a orientación:
transforma $omega$ en $- omega$. Por iso, conservar só a área absoluta non
abonda para que unha transformación sexa canónica.

Imaxinemos agora que preparamos moitas veces un experimento, con pequenas
diferenzas na posición e no momento iniciais. No espazo de fases, esas
preparacións forman unha nube de puntos que ocupa unha rexión $S_(0)$. Cada
punto segue a súa propia traxectoria. A nube pode estirarse, inclinarse ou
adquirir formas complicadas, pero a súa área consérvase,

$
    cal(A)(S_(t))= cal(A)(S_(0)).
$

Aquí $S_(t)$ é a rexión que resulta de facer evolucionar todos os puntos de
$S_(0)$ durante o mesmo tempo. Esta é a versión do _teorema de Liouville_ para
un grao de liberdade.

A conservación da área permite así estudar conxuntos de preparacións, ademais
de traxectorias individuais, e é unha peza fundamental da mecánica estatística.

== Motivación

En física teórica é moi importante descubrir que fenómenos distintos comparten
unha mesma estrutura matemática. Isto permite trasladar ferramentas: unha
maneira de estudar simetrías na mecánica clásica pode servir para comprender
estados cuánticos ou cordas. A estrutura simpléctica aparece na mecánica
celeste, onde se emprega para construír algoritmos que seguen órbitas durante
tempos moi longos respectando a xeometría do movemento. Tamén aparece nos
fluídos e nos plasmas, frecuentemente a través de estruturas de Poisson máis
xerais, que permiten organizar as súas ecuacións e cantidades conservadas.

Un dos exemplos máis interesantes está na mecánica cuántica. O espazo dos
estados tamén posúe unha estrutura simpléctica. A cada operador observable
podemos asociarlle unha función, o seu valor medio en cada estado.

A relación chega mesmo aos corchetes que xa coñecemos. Se $F$ e $G$ son os
valores medios dos operadores $hat(F)$ e $hat(G)$, o corchete de Poisson
definido nesta xeometría cuántica satisfai

$
    {F,G }(psi)
    =
    frac(1, i planck) chevron.l psi |[hat(F),hat(G) ]| psi chevron.r.
$

As ferramentas que empregamos para estudar transformacións e simetrías clásicas
reaparecen na descrición cuántica.

Outro exemplo sorprendente é a dualidade T en teoría de cordas. Pode
interpretarse como unha transformación canónica no espazo de fases dunha corda,

$
    P                     = 1/(2 pi alpha') partial_sigma tilde(X, size: #130%),
    quad
    tilde(P, size: #130%) = 1/(2 pi alpha') partial_sigma       X.
$

Esta transformación preserva a estrutura simpléctica e relaciona dúas
descricións fisicamente equivalentes, intercambiando os modos de momento e
enrolamento dunha corda nunha dimensión circular compacta.

Existe tamén unha vertente práctica en aprendizaxe automática e control. Unha
rede neuronal pode aprender un Hamiltoniano a partir de traxectorias observadas
e utilizar as ecuacións de Hamilton para predicir o movemento.

O valor de recoñecer unha estrutura común está en poder reutilizar técnicas
para xerar transformacións, identificar cantidades conservadas e comparar
descricións físicas. Unha ferramenta aprendida estudando unha partícula
convértese así nun punto de partida para investigar luz cuántica, cordas ou
buratos negros.


== Para saber máis

Para aqueles lectores interesados en profundar nos conceptos expostos neste
artigo, recoméndanse a obra @arnold, a cal ofrece un tratamento rigoroso da
mecánica Hamiltoniana, da xeometría simpléctica e das transformacións
canónicas. É a referencia principal que usei neste artigo.

#CrearBibliografia(
    "/revistas/007/bibliografia_ANDRES_VC.bib",
)
