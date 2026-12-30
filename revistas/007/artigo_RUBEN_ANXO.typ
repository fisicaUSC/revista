#import("/estilo.typ"): *

#show: Artigo.with(
  titulo    : [Caeu un Problema do Milenio ante a IA?],  
  subtitulo : [O caso Navier-Stokes],
  autoria   : [Rubén Pérez Lagares e Anxo Fariña Biasi],
  tema      : "ACTUALIDADE"
)

#show: columns

O 8 de setembro de 2026, OpenAI, a empresa detrás de ChatGPT, anunciou 
que, grazas a un dos seus modelos máis avanzados, resolveu o Problema do 
Milenio de Navier--Stokes. Isto suporía un fito na historia da ciencia, 
mais á súa vez plantexa cuestións importantes sobre cal é o futuro da 
investigación.
	
== Os Problemas do Milenio	
	
No ano 2000, o Clay Mathematics Institute (CMI) publica unha lista de 
sete problemas matemáticos especialmente difíciles e resistentes aos 
métodos dispoñibles na época. Para cada un estableceu un premio dun 
millón de dólares @clay2026, de modo que estes retos serviran 
para sinalar direccións importantes nas que centrar a investigación en 
matemáticas. Estes son:
- A hipótese de Riemann @clayriemann.
- O problema de P fronte a NP @claypnp.
- A conxectura de Hodge @clayhodge.
- A conxectura de Poincaré @claypoincare.
- A conxectura de Birch e Swinnerton-Dyer @claybsd.
- Existencia e salto de masa (#emph[mass gap]) da teoría de 
  Yang--Mills @clayyangmills.
- Existencia e regularidade das ecuacións de Navier--Stokes 
  @claynavierstokes.

Dous deles, o sexto e o sétimo, nacen directamente da física: un da 
teoría cuántica de campos e outro da mecánica de fluidos.
	
Só a conxectura de Poincaré foi recoñecida oficialmente como resolta. 
Grigori Perelman publicou os resultados clave en 2002 e 2003, e a súa 
demostración foi examinada durante anos; a comunidade deuna por válida 
cara a 2006 e o CMI concedeulle o premio en 2010 (que Perelman rexeitou).
    
Deste caso é esencial quedarse co seguinte: #strong[anunciar unha 
posible solución e validar esa solución son dúas cousas distintas.]
   
== Que son as ecuacións de Navier--Stokes? 
    
No día a día, as ecuacións da física empréganse para obter descricións 
precisas sobre como evolucionarán os distintos sistema físicos.
Un claro exemplo disto témolo nas ecuacións de Navier--Stokes, que 
describen a dinámica dos fluidos.  // (líquidos y gases). 
Con elas modélanse fenómenos que van dende a auga que flúe por unha 
tubaxe ata os tornados, as correntes oceánicas, a atmosfera ou o fluxo 
de aire arredor da á dun avión.

#figure(
  grid(
    columns: 2,
    column-gutter: 1em,
    image(
      width: 100%,
      "/revistas/007/imaxes/RUBEN_ANXO_Navier.jpg"
    ),
    image(
      width: 100%,
      "/revistas/007/imaxes/RUBEN_ANXO_Stokes.jpg"
    ),
  ),
  caption: [
    Claude-Louis Navier (esquerda) e George G. Stokes (dereita).
  ]
) <fig:NS>

Para este problema considérase a versión #emph[incompresible] das 
ecuacións de Navier--Stokes (en adiante, N--S) con densidade constante 
fixada igual a 1. Esta versión emprégase xeralmente para modelizar 
líquidos, xa que estes presentan maior resistencia á compresión que os 
gases, para velocidades moito menores que as do son:
$
  partial_t bold(upright(u)) + (bold(upright(u)) dot.c nabla)
  bold(upright(u)) = - nabla p + nu Delta bold(upright(u)) + 
  bold(upright(f))
$ <eq:forz>
$
  nabla dot.c bold(upright(u)) = 0   
$ <eq:incom>               

A ecuación @eq:forz equivale á segunda lei de Newton definida en tempo 
$t$ e o espazo $bold(upright(x))$, onde 
$bold(upright(u))(t,bold(upright(x)))$ é a velocidade local do fluído. 
O membro esquerdo é a aceleración do fluído: a variación da velocidade 
no tempo $partial_t bold(upright(u))$ máis un termo de transporte 
$(bold(upright(u)) dot.c nabla) bold(upright(u))$, denominado 
convección. O lado dereito desa ecuación recolle as forzas por unidade 
de masa: o gradente da presión $p(t,bold(upright(x)))$, a fricción 
interna ou viscosidade, con coeficiente $nu$, e unha forza externa 
$bold(upright(f))(t,bold(upright(x)))$ (por exemplo, a gravidade). 
A ec. <eq:incom> expresa a condición de incompresibilidade do fluido. 
	
A forma final das ecuacións de Navier--Stokes foi proposta en 1845 e, 
a día de hoxe, constitúe un dos modelos con maior actividade 
investigadora, experimental, teórica, e computational: 
#strong[a física non remata unha vez se atopan as ecuacións do 
movemento, se non cando se é capaz de responder todas as preguntas 
sobre as súas solucións.] Aquí reside a maior dificultade destes modelos.
	
== O Problema do Milenio de Navier--Stokes
	
Un podería pensar que o Problema do Milenio consiste en atopar unha 
solución ás ecuacións dadas, pero isto é, de feito, un exercicio 
académico (na USC ensínase en Mecánica Clásica III). A cuestión que se 
plantexa é #emph[demostrar que un estado fisicamente "razoable" 
evoluciona a novos estados "razoables"]. Nunha linguaxe máis técnica: 
débese comprobar que #emph[unha solución regular para calquera condición 
inicial física mantense regular para todo tempo].

Supoñamos un fluido incompresible, cuxo estado inicial é perfectamente 
regular (tóda-las súas derivadas son continuas) e de enerxía finita. 
Pode aparecer, en certo momento, unha #emph[singularidade]: unha rexión 
onde a velocidade (ou algunha das súas derivadas) crece sen límite? Se 
ocorrese, un modelo central da física clásica podería deixar de ter 
sentido físico cerca dese instante.

A formulación oficial débese a Charles Fefferman @claynavierstokes. 
Nela, explícanse as condicións que o fluído debe cumprir, xunto con 
#strong[catro enunciados], aínda que con atopar a solución dun deles, 
o problema consideraríase resolto. Os dous primeros, un fluido que enche 
(A) todo o espazo e (B) una "caixa" con condicións de fronteira 
periódicas, piden demostrar que hai solucións suaves globais #emph[sen 
forza externa] ($bold(upright(f)) = 0$); é dicir, que, en ausencia de 
forza externa, non desenrole singularidades. Os dous últimos, novamente 
(C) no espazo e (D) nunha "caixa" periódica, piden dar cun 
#emph[contraexemplo] ao anterior, admitindo neste caso unha forza 
externa (regular): encontrar una condición físicamente razonable que 
remate desenrrolando una singularidade cando $t arrow oo$. A posible 
solución de OpenAI considera os casos ca forza externa, deixando os 
enunciados (A) e (B) sen resposta. A maioría dos investigadores 
consideraron esas dúas primeiras opcións en os enunciados (C) e (D) sen 
forza externa ($bold(upright(f)) = 0$) a "pregunta física" máis natural.

Profundizando un pouco na pregunta, esta nace da tensión entre dous 
elementos dos fluidos. Por un lado, a viscosidade (o termo 
$nu Delta bold(upright(u))$); que oponse a aumentos moi localizados na 
velocidade; por outro, a non linealidade ($bold(upright(u)) dot.c 
nabla bold(upright(u))$) que tende a concentrar e aumentar a velocidade. 
O problema é demostrar rigorosamente que mecanismo se acaba impoñendo: 
se o incremento desmesurado da velocidade do fluído ata chegar a 
infinito en puntos concretos ou a homoxeneización do devandito campo de 
velocidades, que prevén a diverxencia da velocidade (ou de calquera das 
súas derivadas). 
	
// El colapso, por ejemplo el gravitacional, o las implosiones son 
// algunos de los mecanismos físicos mejor conocidos que terminan 
// formando una singularidad. Sin embargo, dado que el fluido no se 
// puede comprimir, la clave del Problema del Milenio de Navier--Stokes 
// se encuentra en comprender si los procesos de rotación permiten la 
// formación de dicha singularidad en presencia de viscosidad. Esta es 
// la verdadera complejidad del problema.
	
Gran parte das singularidades que coñecemos danse por colapso (por 
exemplo gravitacional), pero aquí hai unha propiedade que impide que 
isto suceda: a #emph[incompresibilidade]. A complexidade do problema 
atópase en comprender se os procesos de rotación permiten a formación 
desa singularidade en presenza de viscosidade. De non considerar a 
incomprensibilidade, o problema xa estaría resolto; é un cálculo que 
pode facerse a nivel de grao.
	
// REFORMULAR PARÁGRAFO: Se non considerasemos incomprensibilidade a 
// resolucion seria inmediarta
    
== O anuncio de OpenAI

O 8 de setembro deste ano, OpenAI publicou na súa web e redes sociais 
que resolvera o Problema de Navier-Stokes, considerando que había unha 
forza externa. Para facelo, din que empregaron uns 10000 axentes dun 
modelo interno @openai2026 funcionando en paralelo durante 88 horas, 
sumado a outras 17 para formalizalo en Lean. Iso si, todo isto cun 
custo, afirma a empresa, de "varios millóns de dólares" (estímase que 
arredor dos 15, tendo en conta os modelos públicos).
	
De ser correcta a súa solución, un fluído inicialmente en repouso pode 
desenvolver unha singularidade en tempo finito en presenza dunha forza 
externa moi particular @openai2026. Segundo a información publicada, o 
traballo consta dun manuscrito dunhas 166 páxinas, sen ningún autor 
humano, e dun repositorio cunha formalización en Lean.

#figure(
  image(
    width: 100%,
    "/revistas/007/imaxes/RUBEN_ANXO_Solucion.jpg"
  ),
  caption: [
    Gráfico da presunta solución: Un vórtice que aumenta a sua 
    velocidade de rotación hasta infinito. A cor laranxa indica unha 
    maior velocidade angular.
  ]
) <fig:placeholder>
	
A imaxe cualitativa é atractiva: un vórtice que xira, concéntrase nas 
direccións transversais ao eixo de rotación e alóngase nas direccións do 
eixo, "espaguetizándose". A rexión central encóllese mentres a 
velocidade crece, a forza externa deséñase de tal modo que permanece 
regular e as ecuacións satisfanse. 
 
De ser correcto o resultado, o modelo de OpenAI habería atopado un 
contraexemplo lexítimo segúndo o texto de Fefferman. Porén, non 
serviría para os enunciados (A,B), xa que a proposta necesita da 
existencia dunha forza externa, e estes enunciados a rexeitan. 
Lembremos, esta é a formulación que muitos consideran físicamente más 
natural. 

// Dada la estrategia utilizada, no parece que esta pueda extenderse 
// directamente al caso sin fuerza externa, por lo que probablemente 
// requeriría una estrategia significativamente diferente.
	
Significa isto que o Problema do Milenio xa está pechado? Aínda non. A 
solución proposta debe ser revisada e validada, por unha banda, por 
expertos no tema e, por outro, debe cumprir as condicións que establece 
o Clay Mathematics Institute, entre elas que a solución sexa publicada 
nun medio cualificado, que pasen polo menos dous anos desde a devandita 
publicación e que alcance a aceptación xeral da comunidade matemática 
@clayrules. O propio Clay describiu o anuncio de setembro como unha 
posible resolución e sinalou que o seu proceso de avaliación é 
deliberadamente pausado @clayannounce, xa que debe actuarse con cautela: 
estes resultados sostéñense sobre detalles técnicos moi complexos que 
deben ser revisados para comprobar que non hai fisuras na lóxica e na 
execución, o que, de non ser así, invalidaría a solución proposta.
	
== Moitos debates sobre a mesa

Unhas das grandes cuestións que xorden de cara ao futuro da ciencia é a 
forma na que esta se desenvolverá. Se as compañías de IA toman certo 
interese en empregar os seus modelos para a resolución deste tipo de 
problemas para mostrar a potencia dos seus modelos. Isto afectaría 
negativamente á nosa forma de facer ciencia: resolver un problema nun 
período de tempo moito máis curto, pero ao eliminar todo o proceso de 
concepción de ideas innovadoras, novos métodos de cálculo e coñecemento, 
perde gran parte do seu valor. A este respecto, o 11 de setembro, 25 
medallistas Fields firmaron unha carta na que se advirte desta situación 
e se pide algún tipo de control sobre este uso da IA.
    
Ligado  a isto, pode que nos estemos achegando a unha elitización do 
mundo científico, no que as aportacións relevantes en matemáticas e 
outras disciplinas teóricas só estean no alcance de aqueles dispostos a 
aportar grandes sumas de diñeiro para manter traballando aos modelos de 
IA. Sobre estes, cabe preguntarse ademais en mans de quenes estarán, 
porque poderíamos acabar nun punto no que nin sequera o propio equipo 
detrás da publicación de artigos sexa capaz de comprendelos.

A este respecto, OpenAI aceptou algunhas críticas e formou a un equipo 
de expertos @Experts. Estes serán os encargados de revisar, comprender 
e transmitir os resultados que se obteñan.

== Significa todo isto que a investigación científica ten os días contados?

A resposta está en entender qué fixo realmente a IA de OpenAI para 
presentar a solución ao PN--S. Vexamos en que contexto sucedeu:

En 1934, Jean Leray amousou resultados fundamentais sobre as ecuacións 
de N--S e as solucións débiles. Dende entón, xeracións de matemáticos 
restrinxiron os mecanismos polos que se pode chegar á formación dunha 
singularidade. Os traballos de Luis Caffarelli e outros investigadores 
permitiron, por exemplo, establecer resultados sobre a  posible 
estrutura de conxuntos singulares. Paralelo a iso, o estudo das 
ecuacións de Euler e como se relacionan cas  ecuacións de N--S(sen 
viscosidade) proporcionou toda unha serie de ferramentas para investigar 
como os mecanismos tipo vórtice poden formar singularidades. Finalmente, 
OpenAI empregou solucións autosimilares, técnicas de pegado de funcións 
e unha idea de utilizar oscilacións de baixa amplitude pero alta 
frecuencia para deseñar solucións que xeren singularidades en presencia 
de forzas externas con certas condicións de regularidade, esta última 
inspirada en ideas de Diego Córdoba y Luis Martínez-Zoroa @cordoba
@cordoba2.

O que o modelo de IA fixo foi combinar todas estas ideas dunha forma moi 
hábil e que, de ser certa a solución, suporía un fito impresionante. 
Quizais esa sexa a nova forma de facer ciencia á que nos diriximos, 
unha na que as boas ideas teñan un peso máis relevante, fronte á 
execución técnica, que podería realizarse mediante intelixencia 
artificial. 

Existen outras moitas preguntas que debemos facernos sobre a ciencia e 
como sociedade ante o cambio tan radical e acelerado que estamos vivindo 
co auxe da IA. O caso Navier-Stokes non é a simple resolución dun 
problema matemático; este marca un punto de inflexión na nosa forma de 
facer ciencia: unha IA demostrou que pode recorrer en horas camiños que 
antes requirirían anos de traballo humano.

== Cousas importantes sucederon dende entón

O texto previo reflicte a situación a 1 de outubro de 2026;
porén, o caso evoluciona extremadamente rápido, polo que
mencionamos dúas actualizacións importantes.

O #emph[6 de outubro] detéctase unha posible fenda no
proceso de validación da proba do PN-S proposta por OpenAI
@grieta. Concretamente, sinálase que o paso da
demostración do problema (escrita en linguaxe "humana")
á linguaxe de "máquina", necesario para a validación
da proba mediante Lean, podería non estar ben feito.
Polo tanto, o que Lean validou podería non corresponder
coa proba proposta por OpenAI. Se as discrepancias son
críticas ou simplemente requiren axustes menores é
unha cuestión que debe ser examinada con coidado.
Aquí volvemos destacar a necesidade de paciencia e
cautela cando se presentan estes traballos, en vez
de deixarse levar polo "hype".

O #emph[20 de novembro] os matemáticos Levent Alpöge
e Tristán Buckmaster, facendo uso de modelos de IA,
fixeron pública unha demostración do problema de
Navier-Stokes sen forza externa @NS_proof_no_force.
De validarse o resultado, isto suporía a resolución dos
catro enunciados do problema: (A) e (B) serían falsos,
unha cuestión que deixaba aberta a proposta de OpenAI.
Curiosamente, esta demostración non utiliza a estratexia
de OpenAI, senón que fai uso da estratexia principal
na que se viña traballando nos últimos anos: atopar
unha solución numérica que suxira a existencia dunha
singularidade e demostrar rigorosamente que está preto
dunha solución que realmente desenvolve esa singularidade.

Dende logo, estamos nun momento de revolución no campo,
e é difícil predicir onde imos chegar. O que está claro
é que a IA chegou para quedar.

// #emph[Nota: este texto reflicte a situación ao 1 de outubro de 2026. 
// A información sobre o caso evoluciona rápido e varias cuestións 
// citadas (verificación, prioridade) seguen abertas.]

#SenCita("Tristan")
#SenCita("claympp")

#CrearBibliografia("/revistas/007/bibliografia_RUBEN_ANXO.bib")
