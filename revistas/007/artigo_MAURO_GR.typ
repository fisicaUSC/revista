#import "/estilo.typ": *

#show: Artigo.with(
  titulo: [Suicidio nunha cuántica sen probabilidades],
  subtitulo: [Todo o posible ocorre, unha teoría psico-física e un macabro
    experimento.],
  autoria: "Mauro Garrido Rodríguez",
  tema: "FILOSOFÍA",
)

#let ket(a) = [
  $lr(|#a chevron.r)$
]

#let bra(a) = [
  $lr(chevron.l #a |)$
]

#let braket(a,b) = [
  $lr(chevron.l #a|#b chevron.r)$
]

#show: columns

== A Interpretación dos Múltiples Mundos

Tanto popularizar a Mecánica Cuántica como desatar a imaxinación da ciencia
ficción; tanto motivar a computación e a cosmoloxía cuánticas como alimentar
especulacións con formas de inmortalidade: tal é o impacto da famosa
Interpretación dos Múltiples Mundos (IMM). Neste artigo esmigallaremos por que
esta interpretación seduce tan rapidamente aos físicos; e como os graves
problemas que enfronta coa noción de probabilidade levan a propostas pouco
ortodoxas que fan do suicidio (e máis da morte) conceptos imposibles ou incluso
paradoxais.

== Problemas coa medida

A gran motivación desta interpretación, así como a de todas as interpretacións
da Mecánica Cuántica (MC), é a de dar resposta ao chamado _Problema da Medida_.
Este xira arredor dunha pregunta moi simple: Como é posible que, sendo o estado
máis xeral da MC aquel que se caracteriza precisamente por non ter valores
definidos (a superposición), a medición sempre nos dea un único resultado de
medida? Como e baixo que circunstancias se dá esta "transmutación"?

$
  ket(psi) = c_(0) ket(0) + c_1 ket(1) arrow.r.long^"?" ket(0)
$

A resposta tradicional (que ademais foi a primeira) vén da man da hexemónica
Interpretación de Copenhague: existe un "colapso" da función de ondas, un salto
inmediato dun estado a outro, cando un aparello de medida (que segue as leis da
Mecánica Clásica) actúa sobre un sistema cuántico. Mais neste marco, o problema
toma outra formulación: onde debuxar a liña entre o que mide e o que é medido?

Aínda que cos seus matices,#footnote[A decoherencia explica a perda da
coherencia por parte dun sistema cuántico ao considerar a influencia do
ambiente, o cal pode considerarse unha "pseudomedida", pero, aínda que pouco
coherente, o estado segue a ser superposto, se non se postula o colapso.] a
resposta que Copenhague dá é... Que a separación é arbitraria. Que a efectos
prácticos un pode escoller onde pór a liña, que depende da consideración do
experimentador ou do teórico. Insatisfactorio verdade? Esta insatisfacción
histórica foi a que alentou e continua alentando á creación do resto de
interpretacións, cada cal coa súa resposta particular ao Problema da Medida.
Unhas discuten se se debe considerar que a MC sexa unha descrición da realidade
e non unha mera ferramenta da información dispoñible (interpretacións
epistémicas), outras, que onde hai que pór esa liña (interpretacións con
colapso) e por último unhas que, remisas, senten nostalxia da Mecánica Clásica
(teorías de variables ocultas).

== Unha $Psi$ para gobernalos a todos

A interpretación que nos ocupará non é ningunha delas. Viría da man dun
doutorando iconoclasta, amante da ciencia ficción e dos paradoxos, que en $1957$
presenta a súa tese: chamábase Hugh Everett III.

#figure(
  image("/revistas/007/imaxes/MAURO_GR_Everett.jpg", width: 40%),
  caption: [Everett cando tiña 34 anos (Wikipedia)],
)

Profundamente descontento co tratamento do Problema da Medida que facía
Copenhague, Everett preguntábase o seguinte: por que dividir o mundo en dous
tipos de sistemas, que obedecen regras distintas? Por que postular un colapso?
Non será mellor coller á MC tal e como é e aplicala a tódolos sistemas? Asumir
que nada colapsa e que a superposición nunca se rompe? Mais esta idea leva a
unha conclusión fundamental: todo o que se entrelace cun sistema cuántico tamén
estará en superposición, incluído o aparello de medida e todo o demais. Se
partimos do sistema orixinal

$
  ket(psi) = c_0 ket(0) + c_1 ket(1)
$

este entrelazarase co aparello de medida,

$
  ket(psi) times.o ket(M) = c_0 ket(0","M_0) + c_1 ket(1"," M_1)
$

despois co ambiente,

$
  ket(psi"," M"," E) =
  c_0 ket(0"," M_0"," E_0) +
  c_1 ket(1"," M_1"," E_1).
$ <ambiente>

ata chegar ao propio experimentador,

$
  ket(psi"," M"," E) times.o ket(#simbolos([\u{f11a}])) = 
  & c_0 ket(0"," M_0"," E_0"," #simbolos([\u{f118}])) + \
  & c_1 ket(1"," M_1"," E_1"," #simbolos([\u{f119}])).
$

Esta cadea de entrelazamentos nunca cesa,#footnote[A superposición continuará
coa diferente memoria e reacción do experimentador con cada resultado,
entrelazando ao resto do ambiente.] ata que, nun tempo infinito,#footnote[Isto
depende de se o universo é finito ou infinito.] chega a abranguer a totalidade
do universo. É unha *función de ondas universal*,

$
  ket(Psi_"univ"(t)) = (ket(psi) times.o ket(M) times.o
    ket(E) times.o ket(#simbolos([\u{f11a}])))_t times.o (...).
$

Polo tanto, a idea non pode ser máis simple: aplicar os principios da MC a
absolutamente todo, sen ningún postulado inicial _ad hoc_. Mais, como podemos
explicar que só vexamos un único resultado se todo segue en superposición? Isto
é debido ao chamado proceso de *decoherencia*. Sen meternos en demasiados
detalles, e tal como o seu nome indica, é a perda de coherencia (é dicir, de
capacidade de interferir) entre os estados cuánticos cando estes se entrelazan
cun ambiente que non podemos ter en conta nas nosas medidas. Dende a nosa
perspectiva, despois deste proceso, os estados pasan a ser (de modo efectivo)
clásicos, aínda que $ket(Psi_"univ")$ seguise a ser coherente.
O Problema da Medida queda así resolto: todo está superposto, mais a
decoherencia provoca _medidas efectivas_, desconecta entre si partes da función
de ondas universal.

O único xeito de explicar que só vexamos un resultado é polo tanto que non
exista un só "eu". Se tódalas "ramas" ou "mundos" #footnote[É dicir, cada unha
das cadeas de autoestados que se volveron independentes entre si.] do universo
son iguais a ollos da MC, entón terán igualmente o mesmo dereito a existir.
Nacen os *múltiples mundos*: cada resultado posible ten concreción real nunha
rama do universo.

== Todo sucedeu, todo sucede, todo sucederá

Moito se pode extraer desta conclusión: acabamos de ampliar a nosa reducida
ontoloxía a unha con potencialmente infinitos universos tan reais como o noso.
Pero o que agora nos interesa é outra cuestión: se tódolos resultados teñen
concreción, entón, por que seguimos usando probabilidades? Tomemos un exemplo
simple que nos axudará a ilustrar estas ideas,#footnote[Na ecuación ignórase a
fase relativa entre os autoestados: unha vez que a decoherencia ten lugar,
esta fase é, na práctica, inobservable.]

$
  ket(psi) = sqrt(0.9) ket(0) + sqrt(0.1) ket(0)
$<estado>

É dicir: no noso laboratorio, un $90 %$ das veces obteremos $ket(0)$,
e o outro $10 %$ $ket(1)$, ao repetir o experimento múltiples veces.
Mais, que significa isto agora? En que sentido é máis probable obter o estado
$ket(0)$, se o observador tamén se divide en dúas copias?

#figure(
  image("/revistas/007/imaxes/MAURO_GR_ramificacion.pdf", width: 90%),
  caption: [Representación da ramificación do universo.],
)

Nun primeiro lugar, poderiamos pensar que a probabilidade é simplemente unha
medida do grao de crenza que temos en estar nunha das ramas unha vez dividido o
mundo (o que se adoita chamar "incerteza auto-locativa" @Carroll. A
decoherencia ocorre moi rápido, de xeito que é natural preguntarse pola rama na
que un aparece. Poderiamos asumir que é igual de probable "espertar" nunha rama
ou noutra, e que é polo tanto cuestión de contar ramas e de ver cal é a
maioritaria fronte ao total, e así deduciríamos a Regra de Born.

Mais abonda con volver ao exemplo para ver por que isto non pode funcionar. Da
ecuación @estado obteremos unicamente dous mundos, non unha proporción de $9$
ramas fronte $1$. De feito, para convencernos aínda máis disto, multipliquemos o
número de ramificacións neste experimento.

O que obtemos é unha diferenza xigantesca. Contar ramas só funciona no caso de
que teñamos un $50 %$ en cada resultado, no resto de casos, obtemos que os
mundos máis probables serían, pola contra, os máis estraños! Por exemplo, no
caso con $N = 10$, o mundo coa maior proporción #footnote[Sen ter en conta a
orde dos resultados.] sería $ket(1"," 0"," 1"," 0"," 1"," 0"," 1"," 0"," 1"," 0)$, o cal con $P(0)= 90 %$ non ten ningún sentido. Isto débese a que a
proporción de mundos que existen é a mesma sempre, con independencia dese 
número que cada un leva asociado e que aquí non coincide coa probabilidade 
(viólase a Regra de Born, $lr(|braket(psi,0)|)^2 eq.not P(0)$, e que agora nos resulta misterio.

#figure(
  image("/revistas/007/imaxes/MAURO_GR_N10.pdf", width: 70%),
  caption: [Experimento con $N = 10$ ($2^(10) = 1024$ mundos)],
)

#figure(
  image("/revistas/007/imaxes/MAURO_GR_N100.pdf", width: 70%),
  caption: [Experimento con $N = 100$ ($2^(100) approx 10^(30)$ mundos)],
)

== Postulando o que non funciona

Deducir a regra de Born a través de primeiros principios na IMM resulta moi
complicado. De feito, moitos expertos coinciden en que a maioría de argumentos
que tentan deducila acaban sendo circulares @Landsman, ou o que é o
mesmo, que dalgún xeito asumen implicitamente a regra para demostrar esta mesma
(caso do propio intento de Everett).

De tódolos xeitos, podemos postular a Regra de Born como un axioma fundamental
do universo (como realmente fan a maior parte de interpretacións) e interpretala
segundo a noción de _probabilidade epistémica_#footnote[Esta distínguese da
"frecuentista" debido a unha noción máis "subxectiva", onde a un evento se lle
asigna un grao de crenza, que depende do coñecemento do observador, aínda que
este grao debe ser asignado de xeito "racional".] que se deu anteriormente,
asumindo que, "erguéndose" un como unha das copias resultantes, terase unha
maior seguridade de estar nunha rama e non noutra, _porque a MC así o dita_.

Mais esta definición comporta un serio problema: só nos permite falar de
probabilidade _a posteriori_, converte á MC nunha teoría que fala do que un
"axente racional" debería de crer, o cal non deixa de resultar estraño nunha
teoría fundamental da natureza.

Pero, por que non darlle sentido á probabilidade _a priori_? Falemos da
identidade persoal e da consciencia.

== Unha teoría psico-física da natureza

É posible que o lector xa pensase con anterioridade nunha alternativa: _Cal é a
probabilidade de aparecer nunha das ramas?_ Mais que comporta unha pequena
dificultade: _quen es ti_? Se tódalas copias son igual de reais, por que había
de considerar unha como especial e chamala "eu"?

Hai poucas cousas que non cambien no ser humano co tempo. Cambiamos de hábitos,
de amizades, de lugar, de gustos, ... Incluso os nosos átomos non son iguais!
Por que entón pensamos que seguimos a ser os mesmos que cando tiñamos $5$ anos?
Este é o problema da identidade persoal, e pódeselle dar unha resposta: todo
cambia, menos o noso estado de consciencia. Sempre vemos o mundo a través dos
mesmos ollos, literalmente: hai unha continuidade na experiencia subxectiva, na
percepción consciente do mundo. Esta é a nosa identidade persoal.

O mesmo sucede na ramificación dun mundo en varios. A túa consciencia divídese,
créanse copias túas, mais con consciencias diferentes: ti só experimentas
continuidade nun mundo, porque a consciencia é case sinónima de ser única, de
non poder darse con outra simultaneamente. Neste sentido, só hai un "eu" e o
resto son meras copias, con consciencias diferentes mais cos mesmos recordos.
Podemos falar de _salto dun mundo a outro_. O resto de consciencias acaban de
ser creadas e os seus recordos son "falsos".

Este é outro xeito de definir a probabilidade, mais que implica un postulado
ousado: que as probabilidades asociadas a cada mundo son as probabilidades de
que as consciencias acaben nunha rama ou outra. Isto implicaría que a
consciencia é algo fundamental no universo (é postular unha dualidade
corpo-mente!), e que a MC estivese conectada cos estados mentais. Benvidos a
unha teoría psico-física da natureza: é a Interpretación das Múltiples Mentes.

== Un macabro experimento

É da man deste postulado (por suposto, lonxe de ser verificado!) co que podemos
sentar as bases dun macabro experimento mental, cuxa premisa, de ser certa,
probaría a veracidade da versión de múltiples mentes da IMM. Se as
probabilidades versan sobre a consciencia, por que non forzar a elección dunha
das ramas eliminando a posibilidade de consciencia nas demais? Isto é, lograr un
estado tal que

$
  ket(psi) = alpha ket("vivo") + beta ket("morto").
$<gato>

Familiar? É o caso do gato de Schrödinger. Un observador externo, posto que se
mantén vivo en tódolos mundos, verá dende a súa perspectiva o estado da ecuación
@gato. Podemos describilo matematicamente dicindo que $ket(psi)$ é o
estado que describe as ramas que terán lugar e que serán reais, mais que a
perspectiva do observador cambia o seu estado subxectivo a través dun
determinado operador "de percepción"

$
  hat(P)_"percep" ket(psi) = alpha ket("vivo," O_V) + beta ket("morto," O_M)
$

onde $O_(V)$ e $O_(M)$ son os estados dun observador externo dependendo de cada
resultado.

O experimento consiste en situarte na posición do gato. Facer depender a túa
vida do resultado do experimento. Dende esta perspectiva, onde só é posible ter
consciencia nunha das ramas

$
  hat(P)'_"percep" ket(psi) = lr((ket("vivo") bra("vivo") times.o 1)) 
  ket(psi) = ket("vivo," O_V),
$

onde o novo estado foi normalizado. Isto é: a túa consciencia sempre salta á
rama na que existe, manténdose sempre nunha das ramas anómalas. A probabilidade
é sempre do $100 %$. O resto de ramas nas que morres existen do mesmo xeito,
mais ti non tomas consciencia delas. Se quixeramos facer o experimento máis
concreto: substitúe o veleno por unha pistola, que ten un $90 %$ de ser activada
ao decaer o átomo radioactivo. O que observarías é que, tras múltiples
repeticións, a pistola nunca se activa! #footnote[En última instancia, dado que
toda causa de morte é en esencia cuántica, podería argumentarse que o
experimento se está a facer continuamente: de aí a "inmortalidade cuántica";
aínda que existen obxeccións a este argumento.]

Podemos calcular (dun xeito pouco rigoroso, habería que ter en conta tamén a
probabilidade de fallo no experimento) cantos intentos do experimento farían
falta para falsear as interpretacións con colapso co mesmo estándar que para o
Bosón de Higgs, $5 sigma$. Se a probabilidade de que unha flutuación aleatoria
supere as $5$ desviacións estándar é

$
  p_(5 sigma) = frac(1, sqrt(2 pi)) integral_(5)^(infinity) e^(- z^(2) slash 2) thin d z approx 3 dot 10^(- 7),
$

e se agora igualamos esta probabilidade coa de supervivencia por azar no
universo con colapso ($0.1^(N)$)

$ 0.1^(N)= 3 dot 10^(- 7) -> N approx 6.5 . $

Isto implica que bastarían $7$ intentos para descartar as interpretacións de
colapso e así confirmar a IMM con máis de $5 sigma$. O único problema (ignorando
a longuísima restra de obxeccións que se poden presentar a este experimento) é
que o experimento non é reproducible. No mundo no que ti sobrevives e os
experimentadores contemplaron o milagre, de seguro que outros laboratorios
tentarían reproducilo. Mais, para facelo, o novo suxeito tería non que
sobrevivir en calquera mundo, senón na rama na que ti o fixeches. E nesa
situación volven aplicar as probabilidades do observador externo. Sería
totalmente improbable que a IMM fose probada para outras identidades
individuais; mais sempre existirán unhas copias para as cales isto si sucedese e
para as cales o experimento fose reproducido.

== Non todo é ciencia ficción

As interpretacións da MC adoitan conducir a visións radicais do universo: é
síntoma do estraña que é a propia teoría. Mais non só conducen a estas ideas de
ciencia ficción. A IMM motivou varios descubrimentos en Física. Dous dos máis
importantes foron a decoherencia e o concepto de ordenador cuántico universal. A
decoherencia explica a perfección por que e baixo que situacións os mundos se
volven independentes; antes do descubrimento era un problema para a formulación
de Everett. En $1985$ David Deutsch formula o modelo do ordenador cuántico
universal buscando un experimento para pór a proba a interpretación.

Así, aínda que por agora non sexa posible afirmar que ningunha interpretación é
a correcta, si amplían o noso entendemento da MC. Permiten que vexamos o mesmo
formalismo dende prismas diferentes, de xeito que se comprende mellor como é a
teoría, e os seus retos. Se cadra a Física terá a súa revolución cando atopemos
a idea que faga encaixar tódalas pezas.

#SenCita("becker2018")
#SenCita("TFG")
#SenCita("WikiQuantumSuicide")
#SenCita("WikiManyWorlds")
#SenCita("Vaidman")
#bibliography("/revistas/007/bibliografia_MAURO_GR.bib")
