# Part one: the map

**Click on a place to go there**, then on its ways out to move around the game. In orange, the steps that ask for something; dotted, the ones with no way back. The original text comes first, then the translation.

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
<a href="#a3" style="left:14px;top:246px"><img src="imagenes/loc_a_03.png" alt="The cabin">3. The cabin</a>
<a href="#a4" style="left:14px;top:130px"><img src="imagenes/loc_a_04.png" alt="Open country">4. Open country</a>
<a href="#a5" style="left:182px;top:130px"><img src="imagenes/loc_a_05.png" alt="Arid land">5. Arid land</a>
<a href="#a6" style="left:350px;top:130px"><img src="imagenes/loc_a_06.png" alt="The lava">6. The lava</a>
<a href="#a7" style="left:518px;top:130px"><img src="imagenes/loc_a_07.png" alt="Broken rocks">7. Broken rocks</a>
<a href="#a8" style="left:350px;top:246px"><img src="imagenes/loc_a_08.png" alt="The hill">8. The hill</a>
<a href="#a9" style="left:518px;top:246px"><img src="imagenes/loc_a_09.png" alt="The precipice">9. The precipice</a>
<a href="#a10" style="left:182px;top:246px"><img src="imagenes/loc_a_10.png" alt="Inside the cabin">10. Inside the cabin</a>
<a href="#a11" style="left:182px;top:362px"><img src="imagenes/loc_a_11.png" alt="The bottom of the well">11. The bottom of the well</a>
<a href="#a12" style="left:518px;top:14px"><img src="imagenes/loc_a_12.png" alt="The volcano">12. The volcano</a>
<a href="#a13" style="left:350px;top:362px"><img src="imagenes/loc_a_13.png" alt="The forest">13. The forest</a>
<a href="#a14" style="left:518px;top:362px"><img src="imagenes/loc_a_14.png" alt="The forest">14. The forest</a>
<a href="#a15" style="left:350px;top:478px"><img src="imagenes/loc_a_15.png" alt="The forest">15. The forest</a>
<a href="#a16" style="left:518px;top:478px"><img src="imagenes/loc_a_16.png" alt="The great tree">16. The great tree</a>
<a href="#a17" style="left:686px;top:478px"><img src="imagenes/loc_a_17.png" alt="Up the tree">17. Up the tree</a>
<a href="#a18" style="left:182px;top:594px"><img src="imagenes/loc_a_18.png" alt="The picnic area">18. The picnic area</a>
<a href="#a19" style="left:350px;top:594px"><img src="imagenes/loc_a_19.png" alt="The grove">19. The grove</a>
<a href="#a20" style="left:350px;top:710px"><img src="imagenes/loc_a_20.png" alt="Thick wood">20. Thick wood</a>
<a href="#a21" style="left:350px;top:826px"><img src="imagenes/loc_a_21.png" alt="The ramp">21. The ramp</a>
<a href="#a22" style="left:350px;top:942px"><img src="imagenes/loc_a_22.png" alt="The ramp">22. The ramp</a>
<a href="#a23" style="left:350px;top:1058px"><img src="imagenes/loc_a_23.png" alt="The spiral">23. The spiral</a>
<a href="#a24" style="left:14px;top:594px"><img src="imagenes/loc_a_24.png" alt="The valley">24. The valley</a>
<a href="#a25" style="left:14px;top:710px"><img src="imagenes/loc_a_25.png" alt="The valley narrows">25. The valley narrows</a>
<a href="#a26" style="left:14px;top:826px"><img src="imagenes/loc_a_26.png" alt="The entrance">26. The entrance</a>
<a href="#a28" style="left:14px;top:942px"><img src="imagenes/loc_a_28.png" alt="The great cliff">28. The great cliff</a>
</div></div>
<p><button id="todas-a" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-a">
<div class="sitio" id="a3"><p><strong>3. The cabin</strong></p>
<p><img src="imagenes/loc_a_03.png" alt="The cabin"></p>
<p>Estás justo en la frontera entre las tierras áridas del Norte y la zona húmeda y boscosa del Sur. Muy cerca hacia el Este hay una cabaña de ladrillos rodeada por un frondoso bosque. Un rio poco caudaloso fluye hacia el Sur.</p>
<p class="trad">You are right on the border between the arid lands of the North and the damp, wooded area of the South. Very close to the East there is a brick cabin surrounded by a leafy forest. A shallow river flows South.</p>
<p><em>The first part starts here.</em></p>
<p class="salidas"><a href="#a4">North: Open country</a><br><a href="#a24">South: The valley</a><br><a href="#a10">East: Inside the cabin</a><br><a href="#a10">In: Inside the cabin</a></p>
</div>
<div class="sitio" id="a4"><p><strong>4. Open country</strong></p>
<p><img src="imagenes/loc_a_04.png" alt="Open country"></p>
<p>En campo abierto, rodeado por escasa vegetación. Un camino va hacia la cabaña y hacia el Este te llega una peste a azufre.</p>
<p class="trad">In open country, surrounded by sparse vegetation. A path leads to the cabin, and from the East comes a stink of sulphur.</p>
<p class="salidas"><a href="#a3">South: The cabin</a><br><a href="#a5">East: Arid land</a></p>
</div>
<div class="sitio" id="a5"><p><strong>5. Arid land</strong></p>
<p><img src="imagenes/loc_a_05.png" alt="Arid land"></p>
<p>Esta es una zona muy árida donde solo crecen malezas espinosas. La fragancia azufrada ya empieza a molestar.</p>
<p class="trad">This is a very arid area where only thorny weeds grow. The sulphurous fragrance is starting to bother you.</p>
<p class="salidas"><a href="#a6">East: The lava</a><br><a href="#a4">West: Open country</a></p>
</div>
<div class="sitio" id="a6"><p><strong>6. The lava</strong></p>
<p><img src="imagenes/loc_a_06.png" alt="The lava"></p>
<p>Estás en un terreno tapizado de lava vomitada por el activo volcán norteño. Hacia el Sur hay una colinita que se eleva suavemente.</p>
<p class="trad">You are on ground carpeted with lava spewed by the active volcano to the north. To the South there is a little hill that rises gently.</p>
<p class="salidas"><a href="#a12">North: The volcano</a><br><a href="#a8">South: The hill</a><br><a href="#a7">East: Broken rocks</a><br><a href="#a5">West: Arid land</a></p>
</div>
<div class="sitio" id="a7"><p><strong>7. Broken rocks</strong></p>
<p><img src="imagenes/loc_a_07.png" alt="Broken rocks"></p>
<p>En éste lugar el paisaje es alucinante, lleno de rocas erosionadas y partidas, mudos testigos de anteriores erupciones producidas por el furioso volcán del Norte.</p>
<p class="trad">In this place the landscape is amazing, full of eroded and broken rocks, silent witnesses of earlier eruptions of the furious volcano in the North.</p>
<p class="salidas"><a href="#a12">North: The volcano</a><br><a href="#a9">South: The precipice</a><br><a href="#a6">West: The lava</a></p>
</div>
<div class="sitio" id="a8"><p><strong>8. The hill</strong></p>
<p><img src="imagenes/loc_a_08.png" alt="The hill"></p>
<p>Desde la colina contemplas el fiero espectáculo de fuego, humo y cenizas producido por el volcán. Hacia el Oeste, a lo lejos, y rodeada de denso bosque, se ve una casita. Una senda parte hacia el Este, y al Sur queda el bosque, tras el cual ves una extraña torre en espiral rodeada de nubes.</p>
<p class="trad">From the hill you gaze at the fierce spectacle of fire, smoke and ash made by the volcano. To the West, far away and surrounded by thick forest, you can see a little house. A path leads East, and to the South lies the forest, behind which you see a strange spiral tower surrounded by clouds.</p>
<p>Here you find: a battery.</p>
<p class="salidas"><a href="#a6">North: The lava</a><br><a href="#a13">South: The forest</a><br><a href="#a9">East: The precipice</a></p>
</div>
<div class="sitio" id="a9"><p><strong>9. The precipice</strong></p>
<p><img src="imagenes/loc_a_09.png" alt="The precipice"></p>
<p>¡Cuidado! Estás al borde del precipicio donde antaño se suicidaban los enanos celosos. Aquí terminan (aparte de las pasiones desenfrenadas) tanto la senda del Oeste como el camino del Norte.</p>
<p class="trad">Careful! You are at the edge of the precipice where jealous dwarfs used to kill themselves long ago. Here end (apart from unbridled passions) both the path from the West and the road from the North.</p>
<p><em>Jump, or walk on into the void, and you die.</em></p>
<p class="salidas"><a href="#a7">North: Broken rocks</a><br><a href="#a8">West: The hill</a></p>
</div>
<div class="sitio" id="a10"><p><strong>10. Inside the cabin</strong></p>
<p><img src="imagenes/loc_a_10.png" alt="Inside the cabin"></p>
<p>Estás en una habitación bastante guarra. Las paredes desconchadas y el suelo roto indican que hace tiempo fué abandonada. Ves la oscura boca de un pozo por la que baja una herrumbrosa escalera.</p>
<p class="trad">You are in a pretty filthy room. The peeling walls and the broken floor show that it was abandoned long ago. You see the dark mouth of a well, with a rusty ladder going down.</p>
<p class="salidas"><a href="#a3">West: The cabin</a><br><a href="#a3">Out: The cabin</a><br><a href="#a11">Down: The bottom of the well</a> <em>(you need the lamp lit to see)</em></p>
</div>
<div class="sitio" id="a11"><p><strong>11. The bottom of the well</strong></p>
<p><img src="imagenes/loc_a_11.png" alt="The bottom of the well"></p>
<p>¡Puaf! El fondo del pozo está casi seco (por suerte para tí, curiosón). Sólo quedan algunos charcos malolientes de agua estancada. La estrechez de las mohosas paredes y el enorme silencio que reina hacen que tengas por única compañía el latido desbocado de tu corazón.</p>
<p class="trad">Yuck! The bottom of the well is almost dry (luckily for you, nosy parker). Only a few smelly puddles of stagnant water are left. The narrow mouldy walls and the enormous silence leave you with no company but the racing beat of your heart.</p>
<p>Here you find: a coin (by examining the puddle).</p>
<p class="salidas"><a href="#a10">Up: Inside the cabin</a></p>
</div>
<div class="sitio" id="a12"><p><strong>12. The volcano</strong></p>
<p><img src="imagenes/loc_a_12.png" alt="The volcano"></p>
<p>El calor que se desprende de la burbujeante lava es asfixiante. Un enorme penacho de cenizas se desprende flotando perezosamente del ardiente magma, dejando una peste cosa mala. Imprudentemente estás haciendo el payaso en el peligroso borde del volcán junto a un enano que rabia de amargura.</p>
<p class="trad">The heat coming off the bubbling lava is stifling. An enormous plume of ash floats lazily up from the burning magma, leaving an awful stink. Rashly, you are playing the fool on the dangerous edge of the volcano, next to a dwarf who is raging with bitterness.</p>
<p>Here you find: a lamp (the dwarf gives it in exchange for the boots).</p>
<p><em>The dwarf jumps into the volcano if you leave and come back without giving him the boots.</em></p>
<p class="salidas"><a href="#a7">South: Broken rocks</a></p>
</div>
<div class="sitio" id="a13"><p><strong>13. The forest</strong></p>
<p><img src="imagenes/loc_a_13.png" alt="The forest"></p>
<p>Esta parte del bosque es muy densa, los árboles te impiden orientarte bien y son todos muy parecidos. Vagas por entre la maleza buscando tu rumbo pero pronto te das cuenta de que estás algo despistadillo.</p>
<p class="trad">This part of the forest is very thick, the trees keep you from getting your bearings and they all look much alike. You wander through the undergrowth looking for your way, but you soon realise you are a little bit lost.</p>
<p class="salidas"><a href="#a16">South: The great tree</a><br><a href="#a14">West: The forest</a><br><a href="#a15">South-west: The forest</a></p>
</div>
<div class="sitio" id="a14"><p><strong>14. The forest</strong></p>
<p><img src="imagenes/loc_a_14.png" alt="The forest"></p>
<p>Esta parte del bosque es muy densa, los árboles te impiden orientarte bien y son todos muy parecidos. Vagas por entre la maleza buscando tu rumbo pero pronto te das cuenta de que estás algo despistadillo.</p>
<p class="trad">This part of the forest is very thick, the trees keep you from getting your bearings and they all look much alike. You wander through the undergrowth looking for your way, but you soon realise you are a little bit lost.</p>
<p class="salidas"><a href="#a13">East: The forest</a></p>
</div>
<div class="sitio" id="a15"><p><strong>15. The forest</strong></p>
<p><img src="imagenes/loc_a_15.png" alt="The forest"></p>
<p>Esta parte del bosque es muy densa, los árboles te impiden orientarte bien y son todos muy parecidos. Vagas por entre la maleza buscando tu rumbo pero pronto te das cuenta de que estás algo despistadillo.</p>
<p class="trad">This part of the forest is very thick, the trees keep you from getting your bearings and they all look much alike. You wander through the undergrowth looking for your way, but you soon realise you are a little bit lost.</p>
<p class="salidas"><a href="#a14">North: The forest</a><br><a href="#a18">South: The picnic area</a><br><a href="#a16">South-east: The great tree</a><br><a href="#a14">West: The forest</a></p>
</div>
<div class="sitio" id="a16"><p><strong>16. The great tree</strong></p>
<p><img src="imagenes/loc_a_16.png" alt="The great tree"></p>
<p>Te encuentras en lo profundo del bosque rodeado por densa vegetación y junto a un enorme árbol con desgajadas ramas que llegan al suelo.</p>
<p class="trad">You are deep in the forest, surrounded by thick vegetation and next to an enormous tree with torn branches that reach the ground.</p>
<p>Here you find: a key (it falls when you shake the branch).</p>
<p class="salidas"><a href="#a15">North: The forest</a><br><a href="#a17">Up: Up the tree</a><br><a href="#a14">East: The forest</a><br><a href="#a14">West: The forest</a><br><a href="#a14">South: The forest</a></p>
</div>
<div class="sitio" id="a17"><p><strong>17. Up the tree</strong></p>
<p><img src="imagenes/loc_a_17.png" alt="Up the tree"></p>
<p>Ya estás sentado entre las ramas del enorme árbol. Tienes una espléndida vista de toda la región. Al Norte queda el fardón volcán. Rodeada de bosque está la casita. Hacia el Oeste un profundo valle se extiende de norte a sur. En la lejanía, al Sur se yergue la misteriosa espiral. Al Este sólo hay vacio y nubes. El sol hace brillar algo en una rama.</p>
<p class="trad">Now you are sitting among the branches of the enormous tree. You have a splendid view of the whole region. To the North is that show-off of a volcano. The little house is surrounded by forest. To the West a deep valley runs from north to south. Far away to the South rises the mysterious spiral. To the East there is only void and clouds. The sun makes something shine on a branch.</p>
<p><em>Jump, or walk on into the void, and you die.</em></p>
<p class="salidas"><a href="#a16">Down: The great tree</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. The picnic area</strong></p>
<p><img src="imagenes/loc_a_18.png" alt="The picnic area"></p>
<p>En ésta zona los enanos hacían sus picnics (aunque las malas lenguas dicen que eran verdaderas orgías). Hay varias sillas junto a una mesa y un árbol con un curioso letrero.</p>
<p class="trad">This is where the dwarfs had their picnics (although gossips say they were real orgies). There are several chairs by a table and a tree with a curious sign.</p>
<p>Here you find: a tortilla (Elfito leaves it).</p>
<p><em>Anything you drop here disappears.</em></p>
<p class="salidas"><a href="#a3">North-west: The cabin</a><br><a href="#a19">East: The grove</a><br><a href="#a24">West: The valley</a></p>
</div>
<div class="sitio" id="a19"><p><strong>19. The grove</strong></p>
<p><img src="imagenes/loc_a_19.png" alt="The grove"></p>
<p>Este es un bosquecillo muy agradable al lado Este del valle. Oyes el murmullo de una corriente de agua cerca.</p>
<p class="trad">This is a very pleasant grove on the East side of the valley. You hear the murmur of running water nearby.</p>
<p class="salidas"><a href="#a20">South: Thick wood</a><br><a href="#a18">West: The picnic area</a></p>
</div>
<div class="sitio" id="a20"><p><strong>20. Thick wood</strong></p>
<p><img src="imagenes/loc_a_20.png" alt="Thick wood"></p>
<p>Aquí el bosque es bastante cerrado, con árboles por todas partes.</p>
<p class="trad">Here the forest is quite thick, with trees everywhere.</p>
<p><em>Elfito is crying here, the second time you come by.</em></p>
<p class="salidas"><a href="#a19">North: The grove</a><br><a href="#a21">South: The ramp</a></p>
</div>
<div class="sitio" id="a21"><p><strong>21. The ramp</strong></p>
<p><img src="imagenes/loc_a_21.png" alt="The ramp"></p>
<p>Estás al comienzo de una maravillosa rampa artificial fabricada en medio del bosque, no se sabe hace cuantos años ni por quien.</p>
<p class="trad">You are at the start of a wonderful man-made ramp built in the middle of the forest, nobody knows how many years ago or by whom.</p>
<p class="salidas"><a href="#a20">North: Thick wood</a><br><a href="#a22">South: The ramp</a></p>
</div>
<div class="sitio" id="a22"><p><strong>22. The ramp</strong></p>
<p><img src="imagenes/loc_a_22.png" alt="The ramp"></p>
<p>Sigues en la rampa artificial construida en medio del bosque. Frente a ti ves la base de una extraña, pero bellísima estructura.</p>
<p class="trad">You are still on the man-made ramp built in the middle of the forest. In front of you is the base of a strange but very beautiful structure.</p>
<p class="salidas"><a href="#a21">North: The ramp</a><br><a href="#a23">South: The spiral</a></p>
</div>
<div class="sitio" id="a23"><p><strong>23. The spiral</strong></p>
<p><img src="imagenes/loc_a_23.png" alt="The spiral"></p>
<p>La rampa te conduce hasta un majestuoso claro. Ante tí se eleva la espiral, pulida, brillante y sobre todo impresionante. Detrás el suelo cae bruscamente.</p>
<p class="trad">The ramp leads you to a majestic clearing. Before you rises the spiral, polished, shining and above all impressive. Behind it the ground drops away sharply.</p>
<p>Here you find: a pair of boots.</p>
<p><em>Jump, or walk on into the void, and you die.</em></p>
<p class="salidas"><a href="#a22">North: The ramp</a></p>
</div>
<div class="sitio" id="a24"><p><strong>24. The valley</strong></p>
<p><img src="imagenes/loc_a_24.png" alt="The valley"></p>
<p>Estás al comienzo del valle, al lado de un alegre arroyuelo que juguetea sobre el lecho rocoso en su camino hacia el Sur. Hay bosque a ambos lados.</p>
<p class="trad">You are at the start of the valley, beside a cheerful brook that plays over its rocky bed on its way South. There is forest on both sides.</p>
<p class="salidas"><a href="#a3">North: The cabin</a><br><a href="#a25">South: The valley narrows</a><br><a href="#a18">East: The picnic area</a><br><a href="#a20">West: Thick wood</a></p>
</div>
<div class="sitio" id="a25"><p><strong>25. The valley narrows</strong></p>
<p><img src="imagenes/loc_a_25.png" alt="The valley narrows"></p>
<p>El valle se hace mas estrecho y profundo. El arroyo es cada vez menos caudaloso, y ahora no tan alegre, porque poco a poco se va filtrando por las numerosas grietas del rocoso lecho.</p>
<p class="trad">The valley gets narrower and deeper. The brook carries less and less water, and is not so cheerful now, because little by little it seeps away through the many cracks in the rocky bed.</p>
<p class="salidas"><a href="#a24">North: The valley</a><br><a href="#a26">South: The entrance</a><br><a href="#a14">East: The forest</a><br><a href="#a13">West: The forest</a></p>
</div>
<div class="sitio" id="a26"><p><strong>26. The entrance</strong></p>
<p><img src="imagenes/loc_a_26.png" alt="The entrance"></p>
<p>Estás en una depresión de 7 mts. El valle se estrecha hacia el Sur. Hay una fuerte reja metálica cerrada con un candado. Detrás de ella se ve una misteriosa entrada a las profundidades.</p>
<p class="trad">You are in a hollow 7 metres deep. The valley narrows to the South. There is a strong metal gate closed with a padlock. Behind it you can see a mysterious entrance to the depths.</p>
<p><em>You go in with exactly five objects: lamp with battery, bottle, key, coin and tortilla. The password you get depends on the state of the lamp and the bottle.</em></p>
<p class="salidas"><a href="#a25">North: The valley narrows</a><br><a href="#a28">South: The great cliff</a><br><a href="#a20">East: Thick wood</a><br><a href="#a20">West: Thick wood</a></p>
</div>
<div class="sitio" id="a28"><p><strong>28. The great cliff</strong></p>
<p><img src="imagenes/loc_a_28.png" alt="The great cliff"></p>
<p>El cañón se abre en lo que fué antes una cascada y hoy sólo un precipicio rocoso. Un enorme cortado parte el paisaje de este a oeste y desde tus 500 mts. de altura tienes una vista maravillosa de las tierras del Sur. Desde el Norte llega el viento a través de la garganta rocosa.</p>
<p class="trad">The canyon opens into what used to be a waterfall and today is only a rocky precipice. An enormous cliff splits the landscape from east to west, and from your height of 500 metres you have a wonderful view of the lands of the South. From the North the wind comes through the rocky gorge.</p>
<p>Here you find: a bottle.</p>
<p><em>Jump, or walk on into the void, and you die.</em></p>
<p class="salidas"><a href="#a26">North: The entrance</a><br><a href="#a20">East: Thick wood</a><br><a href="#a20">West: Thick wood</a></p>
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

The ones that show the letters AD have no picture of their own: the game puts that one in all of them.

## The gate

The picture of the entrance changes: with the padlock, without it, and open.

![the gate without its padlock](imagenes/reja_sin_candado.png)

![the gate, open](imagenes/reja_abierta.png)
