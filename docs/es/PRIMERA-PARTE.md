# Primera parte: el mapa

**Pulsa en una localidad para ir a ella**, y luego en sus salidas para moverte por el juego. En naranja, los pasos que piden algo; de puntos, los que no tienen vuelta.

<style>
.mapa{overflow:auto;border:1px solid #333;background:#07070c;max-height:560px}
.mapa .plano{position:relative}
.mapa svg{position:absolute;left:0;top:0}
.mapa a{position:absolute;width:128px;font-size:11px;line-height:1.25;text-align:center;text-decoration:none;color:#cfcfe6;background:#07070c}
.mapa img{display:block;width:128px;height:60px;border:2px solid #444;margin:0;image-rendering:pixelated}
.mapa a:hover img,.mapa a.aqui img{border-color:#ffd75f}
.mapa a.aqui{color:#ffd75f}
.sitio{border-top:1px solid #333;padding:14px 0}
.sitio img{width:512px;max-width:100%;image-rendering:pixelated}
.sitio .trad{color:#9a9ab4;font-style:italic}
.sitio .salidas a{display:inline-block;border:1px solid #555;padding:4px 10px;margin:3px 6px 3px 0;text-decoration:none}
.uno .sitio{display:none}
.uno .sitio.ver{display:block}
</style>
<div class="mapa" id="mapa-a"><div class="plano" style="width:832px;height:1164px">
<svg width="832" height="1164"><line x1="78" y1="276" x2="78" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="276" x2="78" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="276" x2="246" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="160" x2="246" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="160" x2="414" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="160" x2="582" y2="44" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="160" x2="414" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="160" x2="582" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="160" x2="582" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="160" x2="582" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="276" x2="582" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="276" x2="246" y2="392" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="392" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="392" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="392" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="508" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="508" x2="246" y2="624" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="508" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="508" x2="750" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="508" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="246" y1="624" x2="78" y2="276" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="246" y1="624" x2="414" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="624" x2="78" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="856" x2="414" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="972" x2="414" y2="1088" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="624" x2="78" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="624" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="740" x2="78" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="740" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="740" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="856" x2="78" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="856" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="972" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#a3" style="left:14px;top:246px"><img src="../imagenes/loc_a_03.png" alt="La cabaña">3. La cabaña</a>
<a href="#a4" style="left:14px;top:130px"><img src="../imagenes/loc_a_04.png" alt="Campo abierto">4. Campo abierto</a>
<a href="#a5" style="left:182px;top:130px"><img src="../imagenes/loc_a_05.png" alt="Zona árida">5. Zona árida</a>
<a href="#a6" style="left:350px;top:130px"><img src="../imagenes/loc_a_06.png" alt="La lava">6. La lava</a>
<a href="#a7" style="left:518px;top:130px"><img src="../imagenes/loc_a_07.png" alt="Rocas partidas">7. Rocas partidas</a>
<a href="#a8" style="left:350px;top:246px"><img src="../imagenes/loc_a_08.png" alt="La colina">8. La colina</a>
<a href="#a9" style="left:518px;top:246px"><img src="../imagenes/loc_a_09.png" alt="El precipicio">9. El precipicio</a>
<a href="#a10" style="left:182px;top:246px"><img src="../imagenes/loc_a_10.png" alt="Dentro de la cabaña">10. Dentro de la cabaña</a>
<a href="#a11" style="left:182px;top:362px"><img src="../imagenes/loc_a_11.png" alt="El fondo del pozo">11. El fondo del pozo</a>
<a href="#a12" style="left:518px;top:14px"><img src="../imagenes/loc_a_12.png" alt="El volcán">12. El volcán</a>
<a href="#a13" style="left:350px;top:362px"><img src="../imagenes/loc_a_13.png" alt="El bosque">13. El bosque</a>
<a href="#a14" style="left:518px;top:362px"><img src="../imagenes/loc_a_14.png" alt="El bosque">14. El bosque</a>
<a href="#a15" style="left:350px;top:478px"><img src="../imagenes/loc_a_15.png" alt="El bosque">15. El bosque</a>
<a href="#a16" style="left:518px;top:478px"><img src="../imagenes/loc_a_16.png" alt="El gran árbol">16. El gran árbol</a>
<a href="#a17" style="left:686px;top:478px"><img src="../imagenes/loc_a_17.png" alt="En el árbol">17. En el árbol</a>
<a href="#a18" style="left:182px;top:594px"><img src="../imagenes/loc_a_18.png" alt="El merendero">18. El merendero</a>
<a href="#a19" style="left:350px;top:594px"><img src="../imagenes/loc_a_19.png" alt="El bosquecillo">19. El bosquecillo</a>
<a href="#a20" style="left:350px;top:710px"><img src="../imagenes/loc_a_20.png" alt="Bosque cerrado">20. Bosque cerrado</a>
<a href="#a21" style="left:350px;top:826px"><img src="../imagenes/loc_a_21.png" alt="La rampa">21. La rampa</a>
<a href="#a22" style="left:350px;top:942px"><img src="../imagenes/loc_a_22.png" alt="La rampa">22. La rampa</a>
<a href="#a23" style="left:350px;top:1058px"><img src="../imagenes/loc_a_23.png" alt="La espiral">23. La espiral</a>
<a href="#a24" style="left:14px;top:594px"><img src="../imagenes/loc_a_24.png" alt="El valle">24. El valle</a>
<a href="#a25" style="left:14px;top:710px"><img src="../imagenes/loc_a_25.png" alt="El valle se estrecha">25. El valle se estrecha</a>
<a href="#a26" style="left:14px;top:826px"><img src="../imagenes/loc_a_26.png" alt="La entrada">26. La entrada</a>
<a href="#a28" style="left:14px;top:942px"><img src="../imagenes/loc_a_28.png" alt="El gran cortado">28. El gran cortado</a>
</div></div>
<p><button id="todas-a" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-a">
<div class="sitio" id="a3"><p><strong>3. La cabaña</strong></p>
<p><img src="../imagenes/loc_a_03.png" alt="La cabaña"></p>
<p>Estás justo en la frontera entre las tierras áridas del Norte y la zona húmeda y boscosa del Sur. Muy cerca hacia el Este hay una cabaña de ladrillos rodeada por un frondoso bosque. Un rio poco caudaloso fluye hacia el Sur.</p>
<p><em>Aquí empieza la primera parte.</em></p>
<p class="salidas"><a href="#a4">Norte: Campo abierto</a><br><a href="#a24">Sur: El valle</a><br><a href="#a10">Este: Dentro de la cabaña</a><br><a href="#a10">Entrar: Dentro de la cabaña</a></p>
</div>
<div class="sitio" id="a4"><p><strong>4. Campo abierto</strong></p>
<p><img src="../imagenes/loc_a_04.png" alt="Campo abierto"></p>
<p>En campo abierto, rodeado por escasa vegetación. Un camino va hacia la cabaña y hacia el Este te llega una peste a azufre.</p>
<p class="salidas"><a href="#a3">Sur: La cabaña</a><br><a href="#a5">Este: Zona árida</a></p>
</div>
<div class="sitio" id="a5"><p><strong>5. Zona árida</strong></p>
<p><img src="../imagenes/loc_a_05.png" alt="Zona árida"></p>
<p>Esta es una zona muy árida donde solo crecen malezas espinosas. La fragancia azufrada ya empieza a molestar.</p>
<p class="salidas"><a href="#a6">Este: La lava</a><br><a href="#a4">Oeste: Campo abierto</a></p>
</div>
<div class="sitio" id="a6"><p><strong>6. La lava</strong></p>
<p><img src="../imagenes/loc_a_06.png" alt="La lava"></p>
<p>Estás en un terreno tapizado de lava vomitada por el activo volcán norteño. Hacia el Sur hay una colinita que se eleva suavemente.</p>
<p class="salidas"><a href="#a12">Norte: El volcán</a><br><a href="#a8">Sur: La colina</a><br><a href="#a7">Este: Rocas partidas</a><br><a href="#a5">Oeste: Zona árida</a></p>
</div>
<div class="sitio" id="a7"><p><strong>7. Rocas partidas</strong></p>
<p><img src="../imagenes/loc_a_07.png" alt="Rocas partidas"></p>
<p>En éste lugar el paisaje es alucinante, lleno de rocas erosionadas y partidas, mudos testigos de anteriores erupciones producidas por el furioso volcán del Norte.</p>
<p class="salidas"><a href="#a12">Norte: El volcán</a><br><a href="#a9">Sur: El precipicio</a><br><a href="#a6">Oeste: La lava</a></p>
</div>
<div class="sitio" id="a8"><p><strong>8. La colina</strong></p>
<p><img src="../imagenes/loc_a_08.png" alt="La colina"></p>
<p>Desde la colina contemplas el fiero espectáculo de fuego, humo y cenizas producido por el volcán. Hacia el Oeste, a lo lejos, y rodeada de denso bosque, se ve una casita. Una senda parte hacia el Este, y al Sur queda el bosque, tras el cual ves una extraña torre en espiral rodeada de nubes.</p>
<p>Aquí hay: una pila eléctrica.</p>
<p class="salidas"><a href="#a6">Norte: La lava</a><br><a href="#a13">Sur: El bosque</a><br><a href="#a9">Este: El precipicio</a></p>
</div>
<div class="sitio" id="a9"><p><strong>9. El precipicio</strong></p>
<p><img src="../imagenes/loc_a_09.png" alt="El precipicio"></p>
<p>¡Cuidado! Estás al borde del precipicio donde antaño se suicidaban los enanos celosos. Aquí terminan (aparte de las pasiones desenfrenadas) tanto la senda del Oeste como el camino del Norte.</p>
<p><em>Si saltas, o sigues hacia el vacío, te matas.</em></p>
<p class="salidas"><a href="#a7">Norte: Rocas partidas</a><br><a href="#a8">Oeste: La colina</a></p>
</div>
<div class="sitio" id="a10"><p><strong>10. Dentro de la cabaña</strong></p>
<p><img src="../imagenes/loc_a_10.png" alt="Dentro de la cabaña"></p>
<p>Estás en una habitación bastante guarra. Las paredes desconchadas y el suelo roto indican que hace tiempo fué abandonada. Ves la oscura boca de un pozo por la que baja una herrumbrosa escalera.</p>
<p class="salidas"><a href="#a3">Oeste: La cabaña</a><br><a href="#a3">Salir: La cabaña</a><br><a href="#a11">Bajar: El fondo del pozo</a> <em>(con la linterna encendida se ve algo)</em></p>
</div>
<div class="sitio" id="a11"><p><strong>11. El fondo del pozo</strong></p>
<p><img src="../imagenes/loc_a_11.png" alt="El fondo del pozo"></p>
<p>¡Puaf! El fondo del pozo está casi seco (por suerte para tí, curiosón). Sólo quedan algunos charcos malolientes de agua estancada. La estrechez de las mohosas paredes y el enorme silencio que reina hacen que tengas por única compañía el latido desbocado de tu corazón.</p>
<p>Aquí hay: una moneda (examinando el charco).</p>
<p class="salidas"><a href="#a10">Subir: Dentro de la cabaña</a></p>
</div>
<div class="sitio" id="a12"><p><strong>12. El volcán</strong></p>
<p><img src="../imagenes/loc_a_12.png" alt="El volcán"></p>
<p>El calor que se desprende de la burbujeante lava es asfixiante. Un enorme penacho de cenizas se desprende flotando perezosamente del ardiente magma, dejando una peste cosa mala. Imprudentemente estás haciendo el payaso en el peligroso borde del volcán junto a un enano que rabia de amargura.</p>
<p>Aquí hay: una linterna (la da el enano a cambio de las botas).</p>
<p><em>El enano se tira al volcán si te vas y vuelves sin darle las botas.</em></p>
<p class="salidas"><a href="#a7">Sur: Rocas partidas</a></p>
</div>
<div class="sitio" id="a13"><p><strong>13. El bosque</strong></p>
<p><img src="../imagenes/loc_a_13.png" alt="El bosque"></p>
<p>Esta parte del bosque es muy densa, los árboles te impiden orientarte bien y son todos muy parecidos. Vagas por entre la maleza buscando tu rumbo pero pronto te das cuenta de que estás algo despistadillo.</p>
<p class="salidas"><a href="#a16">Sur: El gran árbol</a><br><a href="#a14">Oeste: El bosque</a><br><a href="#a15">Suroeste: El bosque</a></p>
</div>
<div class="sitio" id="a14"><p><strong>14. El bosque</strong></p>
<p><img src="../imagenes/loc_a_14.png" alt="El bosque"></p>
<p>Esta parte del bosque es muy densa, los árboles te impiden orientarte bien y son todos muy parecidos. Vagas por entre la maleza buscando tu rumbo pero pronto te das cuenta de que estás algo despistadillo.</p>
<p class="salidas"><a href="#a13">Este: El bosque</a></p>
</div>
<div class="sitio" id="a15"><p><strong>15. El bosque</strong></p>
<p><img src="../imagenes/loc_a_15.png" alt="El bosque"></p>
<p>Esta parte del bosque es muy densa, los árboles te impiden orientarte bien y son todos muy parecidos. Vagas por entre la maleza buscando tu rumbo pero pronto te das cuenta de que estás algo despistadillo.</p>
<p class="salidas"><a href="#a14">Norte: El bosque</a><br><a href="#a18">Sur: El merendero</a><br><a href="#a16">Sureste: El gran árbol</a><br><a href="#a14">Oeste: El bosque</a></p>
</div>
<div class="sitio" id="a16"><p><strong>16. El gran árbol</strong></p>
<p><img src="../imagenes/loc_a_16.png" alt="El gran árbol"></p>
<p>Te encuentras en lo profundo del bosque rodeado por densa vegetación y junto a un enorme árbol con desgajadas ramas que llegan al suelo.</p>
<p>Aquí hay: una llave (cae al agitar la rama).</p>
<p class="salidas"><a href="#a15">Norte: El bosque</a><br><a href="#a17">Subir: En el árbol</a><br><a href="#a14">Este: El bosque</a><br><a href="#a14">Oeste: El bosque</a><br><a href="#a14">Sur: El bosque</a></p>
</div>
<div class="sitio" id="a17"><p><strong>17. En el árbol</strong></p>
<p><img src="../imagenes/loc_a_17.png" alt="En el árbol"></p>
<p>Ya estás sentado entre las ramas del enorme árbol. Tienes una espléndida vista de toda la región. Al Norte queda el fardón volcán. Rodeada de bosque está la casita. Hacia el Oeste un profundo valle se extiende de norte a sur. En la lejanía, al Sur se yergue la misteriosa espiral. Al Este sólo hay vacio y nubes. El sol hace brillar algo en una rama.</p>
<p><em>Si saltas, o sigues hacia el vacío, te matas.</em></p>
<p class="salidas"><a href="#a16">Bajar: El gran árbol</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. El merendero</strong></p>
<p><img src="../imagenes/loc_a_18.png" alt="El merendero"></p>
<p>En ésta zona los enanos hacían sus picnics (aunque las malas lenguas dicen que eran verdaderas orgías). Hay varias sillas junto a una mesa y un árbol con un curioso letrero.</p>
<p>Aquí hay: una tortilla (la deja Elfito).</p>
<p><em>Todo lo que dejes en el suelo aquí desaparece.</em></p>
<p class="salidas"><a href="#a3">Noroeste: La cabaña</a><br><a href="#a19">Este: El bosquecillo</a><br><a href="#a24">Oeste: El valle</a></p>
</div>
<div class="sitio" id="a19"><p><strong>19. El bosquecillo</strong></p>
<p><img src="../imagenes/loc_a_19.png" alt="El bosquecillo"></p>
<p>Este es un bosquecillo muy agradable al lado Este del valle. Oyes el murmullo de una corriente de agua cerca.</p>
<p class="salidas"><a href="#a20">Sur: Bosque cerrado</a><br><a href="#a18">Oeste: El merendero</a></p>
</div>
<div class="sitio" id="a20"><p><strong>20. Bosque cerrado</strong></p>
<p><img src="../imagenes/loc_a_20.png" alt="Bosque cerrado"></p>
<p>Aquí el bosque es bastante cerrado, con árboles por todas partes.</p>
<p><em>Aquí llora Elfito, la segunda vez que pasas.</em></p>
<p class="salidas"><a href="#a19">Norte: El bosquecillo</a><br><a href="#a21">Sur: La rampa</a></p>
</div>
<div class="sitio" id="a21"><p><strong>21. La rampa</strong></p>
<p><img src="../imagenes/loc_a_21.png" alt="La rampa"></p>
<p>Estás al comienzo de una maravillosa rampa artificial fabricada en medio del bosque, no se sabe hace cuantos años ni por quien.</p>
<p class="salidas"><a href="#a20">Norte: Bosque cerrado</a><br><a href="#a22">Sur: La rampa</a></p>
</div>
<div class="sitio" id="a22"><p><strong>22. La rampa</strong></p>
<p><img src="../imagenes/loc_a_22.png" alt="La rampa"></p>
<p>Sigues en la rampa artificial construida en medio del bosque. Frente a ti ves la base de una extraña, pero bellísima estructura.</p>
<p class="salidas"><a href="#a21">Norte: La rampa</a><br><a href="#a23">Sur: La espiral</a></p>
</div>
<div class="sitio" id="a23"><p><strong>23. La espiral</strong></p>
<p><img src="../imagenes/loc_a_23.png" alt="La espiral"></p>
<p>La rampa te conduce hasta un majestuoso claro. Ante tí se eleva la espiral, pulida, brillante y sobre todo impresionante. Detrás el suelo cae bruscamente.</p>
<p>Aquí hay: una pareja de botas.</p>
<p><em>Si saltas, o sigues hacia el vacío, te matas.</em></p>
<p class="salidas"><a href="#a22">Norte: La rampa</a></p>
</div>
<div class="sitio" id="a24"><p><strong>24. El valle</strong></p>
<p><img src="../imagenes/loc_a_24.png" alt="El valle"></p>
<p>Estás al comienzo del valle, al lado de un alegre arroyuelo que juguetea sobre el lecho rocoso en su camino hacia el Sur. Hay bosque a ambos lados.</p>
<p class="salidas"><a href="#a3">Norte: La cabaña</a><br><a href="#a25">Sur: El valle se estrecha</a><br><a href="#a18">Este: El merendero</a><br><a href="#a20">Oeste: Bosque cerrado</a></p>
</div>
<div class="sitio" id="a25"><p><strong>25. El valle se estrecha</strong></p>
<p><img src="../imagenes/loc_a_25.png" alt="El valle se estrecha"></p>
<p>El valle se hace mas estrecho y profundo. El arroyo es cada vez menos caudaloso, y ahora no tan alegre, porque poco a poco se va filtrando por las numerosas grietas del rocoso lecho.</p>
<p class="salidas"><a href="#a24">Norte: El valle</a><br><a href="#a26">Sur: La entrada</a><br><a href="#a14">Este: El bosque</a><br><a href="#a13">Oeste: El bosque</a></p>
</div>
<div class="sitio" id="a26"><p><strong>26. La entrada</strong></p>
<p><img src="../imagenes/loc_a_26.png" alt="La entrada"></p>
<p>Estás en una depresión de 7 mts. El valle se estrecha hacia el Sur. Hay una fuerte reja metálica cerrada con un candado. Detrás de ella se ve una misteriosa entrada a las profundidades.</p>
<p><em>Se entra con cinco objetos justos: linterna con pila, botella, llave, moneda y tortilla. La clave que te da depende de cómo lleves la linterna y la botella.</em></p>
<p class="salidas"><a href="#a25">Norte: El valle se estrecha</a><br><a href="#a28">Sur: El gran cortado</a><br><a href="#a20">Este: Bosque cerrado</a><br><a href="#a20">Oeste: Bosque cerrado</a></p>
</div>
<div class="sitio" id="a28"><p><strong>28. El gran cortado</strong></p>
<p><img src="../imagenes/loc_a_28.png" alt="El gran cortado"></p>
<p>El cañón se abre en lo que fué antes una cascada y hoy sólo un precipicio rocoso. Un enorme cortado parte el paisaje de este a oeste y desde tus 500 mts. de altura tienes una vista maravillosa de las tierras del Sur. Desde el Norte llega el viento a través de la garganta rocosa.</p>
<p>Aquí hay: una botella.</p>
<p><em>Si saltas, o sigues hacia el vacío, te matas.</em></p>
<p class="salidas"><a href="#a26">Norte: La entrada</a><br><a href="#a20">Este: Bosque cerrado</a><br><a href="#a20">Oeste: Bosque cerrado</a></p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-a'),m=document.getElementById('mapa-a'),b=document.getElementById('todas-a');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#a"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('a3',false);
})();
</script>

Las que enseñan el rótulo AD no tienen dibujo propio: el juego pone ese en todas ellas.

## La reja

El dibujo de la entrada cambia: con candado, sin él y abierta.

![la reja sin candado](../imagenes/reja_sin_candado.png)

![la reja abierta](../imagenes/reja_abierta.png)
