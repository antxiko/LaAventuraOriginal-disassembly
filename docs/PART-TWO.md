# Part two: the map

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
<div class="mapa" id="mapa-b"><div class="plano" style="width:1672px;height:932px">
<svg width="1672" height="932"><line x1="1590" y1="44" x2="1422" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="44" x2="1254" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="44" x2="1086" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="44" x2="1422" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="44" x2="918" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="44" x2="918" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="160" x2="582" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="160" x2="1254" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="160" x2="750" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="160" x2="414" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="160" x2="582" y2="160" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="160" x2="414" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="160" x2="414" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="160" x2="414" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="392" x2="750" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="392" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="392" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="392" x2="414" y2="276" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="392" x2="1086" y2="44" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="508" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="508" x2="246" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="508" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="246" y1="508" x2="78" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="508" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="508" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="44" x2="246" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="44" x2="78" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="44" x2="78" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="160" x2="78" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="276" x2="78" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="392" x2="918" y2="508" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="392" x2="1254" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="276" x2="1254" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="276" x2="1254" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="160" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="160" x2="1422" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="160" x2="1422" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="624" x2="1254" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="624" x2="1422" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="624" x2="1590" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="508" x2="750" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="508" x2="918" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="508" x2="750" y2="392" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="392" x2="750" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="392" x2="1086" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="740" x2="1086" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="740" x2="1422" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="740" x2="1086" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="740" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="856" x2="918" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="856" x2="750" y2="856" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="856" x2="1086" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="740" x2="1086" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="624" x2="1254" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="624" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="508" x2="1422" y2="508" stroke="#b8862f" stroke-width="3"/><line x1="1422" y1="508" x2="1422" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="582" y2="624" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="624" x2="750" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="856" x2="582" y2="856" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="624" x2="750" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="740" x2="582" y2="740" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="856" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#b3" style="left:1526px;top:14px"><img src="imagenes/loc_b_03.png" alt="The entrance">3. The entrance</a>
<a href="#b4" style="left:1358px;top:14px"><img src="imagenes/loc_b_04.png" alt="The passage">4. The passage</a>
<a href="#b5" style="left:1190px;top:14px"><img src="imagenes/loc_b_05.png" alt="The carved text">5. The carved text</a>
<a href="#b7" style="left:1022px;top:14px"><img src="imagenes/loc_b_07.png" alt="Stone waterfalls">7. Stone waterfalls</a>
<a href="#b8" style="left:854px;top:14px"><img src="imagenes/loc_b_08.png" alt="The hole">8. The hole</a>
<a href="#b9" style="left:854px;top:130px"><img src="imagenes/loc_b_09.png" alt="Hall of Mists">9. Hall of Mists</a>
<a href="#b10" style="left:686px;top:130px"><img src="imagenes/loc_b_10.png" alt="The fissure">10. The fissure</a>
<a href="#b11" style="left:518px;top:130px"><img src="imagenes/loc_b_11.png" alt="The crystal bridge">11. The crystal bridge</a>
<a href="#b12" style="left:350px;top:130px"><img src="imagenes/loc_b_12.png" alt="West side">12. West side</a>
<a href="#b14" style="left:350px;top:246px"><img src="imagenes/loc_b_14.png" alt="Small maze">14. Small maze</a>
<a href="#b15" style="left:350px;top:362px"><img src="imagenes/loc_b_15.png" alt="Small maze">15. Small maze</a>
<a href="#b16" style="left:518px;top:362px"><img src="imagenes/loc_b_16.png" alt="Small maze">16. Small maze</a>
<a href="#b17" style="left:350px;top:478px"><img src="imagenes/loc_b_17.png" alt="Small maze">17. Small maze</a>
<a href="#b18" style="left:182px;top:478px"><img src="imagenes/loc_b_18.png" alt="Small maze">18. Small maze</a>
<a href="#b19" style="left:14px;top:478px"><img src="imagenes/loc_b_19.png" alt="The pirate&#x27;s lair">19. The pirate&#x27;s lair</a>
<a href="#b20" style="left:350px;top:14px"><img src="imagenes/loc_b_20.png" alt="Oval corridors">20. Oval corridors</a>
<a href="#b21" style="left:182px;top:14px"><img src="imagenes/loc_b_21.png" alt="Oval corridors">21. Oval corridors</a>
<a href="#b22" style="left:14px;top:14px"><img src="imagenes/loc_b_22.png" alt="Oval corridors">22. Oval corridors</a>
<a href="#b23" style="left:14px;top:130px"><img src="imagenes/loc_b_23.png" alt="Oval corridors">23. Oval corridors</a>
<a href="#b24" style="left:14px;top:246px"><img src="imagenes/loc_b_24.png" alt="Oval corridors">24. Oval corridors</a>
<a href="#b25" style="left:14px;top:362px"><img src="imagenes/loc_b_25.png" alt="The machine">25. The machine</a>
<a href="#b38" style="left:1190px;top:362px"><img src="imagenes/loc_b_38.png" alt="The throne">38. The throne</a>
<a href="#b39" style="left:1190px;top:246px"><img src="imagenes/loc_b_39.png" alt="The sloping passage">39. The sloping passage</a>
<a href="#b40" style="left:1190px;top:130px"><img src="imagenes/loc_b_40.png" alt="The Acoustic Room">40. The Acoustic Room</a>
<a href="#b41" style="left:1022px;top:130px"><img src="imagenes/loc_b_41.png" alt="The lookout">41. The lookout</a>
<a href="#b49" style="left:1190px;top:594px"><img src="imagenes/loc_b_49.png" alt="The sea room">49. The sea room</a>
<a href="#b50" style="left:1358px;top:594px"><img src="imagenes/loc_b_50.png" alt="Sloping corridor">50. Sloping corridor</a>
<a href="#b51" style="left:1526px;top:594px"><img src="imagenes/loc_b_51.png" alt="The end of the corridor">51. The end of the corridor</a>
<a href="#b53" style="left:854px;top:478px"><img src="imagenes/loc_b_53.png" alt="The secret room">53. The secret room</a>
<a href="#b54" style="left:686px;top:478px"><img src="imagenes/loc_b_54.png" alt="The dragon&#x27;s den">54. The dragon&#x27;s den</a>
<a href="#b55" style="left:686px;top:362px"><img src="imagenes/loc_b_55.png" alt="The mirror">55. The mirror</a>
<a href="#b56" style="left:686px;top:246px"><img src="imagenes/loc_b_56.png" alt="The lagoon">56. The lagoon</a>
<a href="#b60" style="left:1190px;top:710px"><img src="imagenes/loc_b_60.png" alt="The Swiss Cheese">60. The Swiss Cheese</a>
<a href="#b64" style="left:854px;top:826px"><img src="imagenes/loc_b_64.png" alt="The West Pit">64. The West Pit</a>
<a href="#b65" style="left:1022px;top:826px"><img src="imagenes/loc_b_65.png" alt="The East Pit">65. The East Pit</a>
<a href="#b66" style="left:854px;top:710px"><img src="imagenes/loc_b_66.png" alt="Two Pits, west">66. Two Pits, west</a>
<a href="#b67" style="left:1022px;top:710px"><img src="imagenes/loc_b_67.png" alt="Two Pits, east">67. Two Pits, east</a>
<a href="#b68" style="left:1358px;top:710px"><img src="imagenes/loc_b_68.png" alt="The soft room">68. The soft room</a>
<a href="#b70" style="left:1022px;top:594px"><img src="imagenes/loc_b_70.png" alt="The oriental room">70. The oriental room</a>
<a href="#b72" style="left:1190px;top:478px"><img src="imagenes/loc_b_72.png" alt="The bedchamber">72. The bedchamber</a>
<a href="#b73" style="left:1358px;top:478px"><img src="imagenes/loc_b_73.png" alt="The magic room">73. The magic room</a>
<a href="#b74" style="left:350px;top:710px"><img src="imagenes/loc_b_74.png" alt="The bridge, south-west">74. The bridge, south-west</a>
<a href="#b75" style="left:518px;top:594px"><img src="imagenes/loc_b_75.png" alt="The bridge, north-east">75. The bridge, north-east</a>
<a href="#b76" style="left:350px;top:826px"><img src="imagenes/loc_b_76.png" alt="The ledge">76. The ledge</a>
<a href="#b77" style="left:1358px;top:362px"><img src="imagenes/loc_b_77.png" alt="The Black room">77. The Black room</a>
<a href="#b78" style="left:686px;top:826px"><img src="imagenes/loc_b_78.png" alt="The giant&#x27;s room">78. The giant&#x27;s room</a>
<a href="#b84" style="left:686px;top:594px"><img src="imagenes/loc_b_84.png" alt="By the volcano">84. By the volcano</a>
<a href="#b88" style="left:686px;top:710px"><img src="imagenes/loc_b_88.png" alt="Before the cage">88. Before the cage</a>
<a href="#b89" style="left:518px;top:710px"><img src="imagenes/loc_b_89.png" alt="The bear&#x27;s cage">89. The bear&#x27;s cage</a>
<a href="#b90" style="left:518px;top:826px"><img src="imagenes/loc_b_90.png" alt="The Great Waterfall">90. The Great Waterfall</a>
<a href="#b91" style="left:1358px;top:130px"><img src="imagenes/loc_b_91.png" alt="The collector">91. The collector</a>
</div></div>
<p><button id="todas-b" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-b">
<div class="sitio" id="b3"><p><strong>3. The entrance</strong></p>
<p><img src="imagenes/loc_b_03.png" alt="The entrance"></p>
<p>Te encuentras en una pequeña cueva, rodeado de húmedas rocas. Los rayos del sol penetran a través de los barrotes de la cerrada reja. Hacia el Oeste sale un pasadizo bajo y oscuro que se pierde en el misterio.</p>
<p class="trad">You are in a small cave, surrounded by damp rock. The rays of the sun come in through the bars of the closed gate. To the West a low, dark passage leads off into the mystery.</p>
<p><em>The second part starts and ends here.</em></p>
<p class="salidas"><a href="#b4">West: The passage</a><br><a href="#b4">West: The passage</a></p>
</div>
<div class="sitio" id="b4"><p><strong>4. The passage</strong></p>
<p><img src="imagenes/loc_b_04.png" alt="The passage"></p>
<p>Gateas trabajosamente sobre cantos rodados en un pasadizo muy bajo. El lugar es muy estrecho, con paredes poco trabajadas y llenas de humedad. Todo parece indicar que era una salida de emergencia. Una suave luminosidad te llega del Este.</p>
<p class="trad">You crawl with difficulty over pebbles in a very low passage. The place is very narrow, with roughly cut walls full of damp. Everything suggests that it was an emergency exit. A soft light reaches you from the East.</p>
<p>Here you find: a cage, a pebble.</p>
<p class="salidas"><a href="#b3">East: The entrance</a><br><a href="#b5">West: The carved text</a></p>
</div>
<div class="sitio" id="b5"><p><strong>5. The carved text</strong></p>
<p><img src="imagenes/loc_b_05.png" alt="The carved text"></p>
<p>El camino de guijarros termina aquí, donde se acumulan todos los desechos arrastrados por el rio. La caverna se hace un poco más amplia y un misterioso cañon continúa hacia el Oeste. Un enigmático texto grabado en la roca rompe la monotonía de la pared.</p>
<p class="trad">The pebble path ends here, where all the rubbish dragged along by the river piles up. The cavern gets a little wider and a mysterious canyon goes on to the West. An enigmatic text carved in the rock breaks the monotony of the wall.</p>
<p>Here you find: a magic wand.</p>
<p class="salidas"><a href="#b4">East: The passage</a><br><a href="#b7">West: Stone waterfalls</a><br><a href="#b91">Xyzzy: The collector</a></p>
</div>
<div class="sitio" id="b7"><p><strong>7. Stone waterfalls</strong></p>
<p><img src="imagenes/loc_b_07.png" alt="Stone waterfalls"></p>
<p>El cañon se abre formando una espléndida cámara llena de pétreas cascadas doradas adornadas con rojas pinceladas de ferrita. El techo está decorado con bellas estalactitas multiformes. En el centro destaca una enorme y labrada estalagmita que se eleva majestuosa. Un pajarillo revolotea por la estancia.</p>
<p class="trad">The canyon opens into a splendid chamber full of golden stone waterfalls decorated with red touches of ferrite. The ceiling is decorated with beautiful stalactites of many shapes. In the centre stands an enormous carved stalagmite that rises majestically. A little bird flutters about the room.</p>
<p class="salidas"><a href="#b5">East: The carved text</a><br><a href="#b8">West: The hole</a></p>
</div>
<div class="sitio" id="b8"><p><strong>8. The hole</strong></p>
<p><img src="imagenes/loc_b_08.png" alt="The hole"></p>
<p>El rústico pasaje de escape hacia el Este termina aquí. A tus pies se abre un agujero por el que escapan tenues retazos de tibia niebla.</p>
<p class="trad">The rustic escape passage to the East ends here. At your feet opens a hole through which faint wisps of warm mist escape.</p>
<p class="salidas"><a href="#b7">East: Stone waterfalls</a><br><a href="#b9">Down: Hall of Mists</a></p>
</div>
<div class="sitio" id="b9"><p><strong>9. Hall of Mists</strong></p>
<p><img src="imagenes/loc_b_09.png" alt="Hall of Mists"></p>
<p>El lado Este de la enorme Cámara de las Nieblas está lleno de cúmulos de denso vapor que se deslizan silenciosamente por la estancia dificultando la visión. Hay una nota en la pared y, entre la niebla, distingues una escalera de piedra que baja aún más hacia desconocidas profundidades.</p>
<p class="trad">The East side of the enormous Hall of Mists is full of banks of thick vapour that slide silently through the room, making it hard to see. There is a note on the wall and, through the mist, you make out a stone staircase that goes down even further into unknown depths.</p>
<p>Here you find: a gold nugget (by blowing the mist away).</p>
<p class="salidas"><a href="#b11">West: The crystal bridge</a><br><a href="#b8">Up: The hole</a><br><a href="#b38">Down: The throne</a><br><a href="#b10">West: The fissure</a></p>
</div>
<div class="sitio" id="b10"><p><strong>10. The fissure</strong></p>
<p><img src="imagenes/loc_b_10.png" alt="The fissure"></p>
<p>Estás junto a una enorme y ancha fisura que parte en dos la cámara. Del abismo salen desagradables ruidos de espesos borboteos y también nace la niebla, muy espesa en ésta zona. El precipicio queda al Oeste.</p>
<p class="trad">You are beside an enormous wide fissure that splits the chamber in two. Unpleasant noises of thick bubbling come from the abyss, and it is also where the mist, very thick here, is born. The precipice is to the West.</p>
<p><em>One step towards the fissure and you die.</em></p>
<p class="salidas"><a href="#b12">West: West side</a><br><a href="#b9">East: Hall of Mists</a><br><a href="#b11">Wave the wand: The crystal bridge</a> <em>(the bridge appears)</em></p>
</div>
<div class="sitio" id="b11"><p><strong>11. The crystal bridge</strong></p>
<p><img src="imagenes/loc_b_11.png" alt="The crystal bridge"></p>
<p>Sigues junto a la impresionante fisura, pero ahora estás junto a un bellísimo puente de mágico cristal multicolor. El precipicio queda al Oeste.</p>
<p class="trad">You are still beside the impressive fissure, but now you are next to a very beautiful bridge of magical multicoloured crystal. The precipice is to the West.</p>
<p>Here you find: a diamond.</p>
<p class="salidas"><a href="#b12">West: West side</a><br><a href="#b9">East: Hall of Mists</a></p>
</div>
<div class="sitio" id="b12"><p><strong>12. West side</strong></p>
<p><img src="imagenes/loc_b_12.png" alt="West side"></p>
<p>Es el lado oeste de la Cámara, aquí no hay tanta niebla y puedes ver varias salidas que se abren hacia los desconocido.</p>
<p class="trad">It is the west side of the Hall; here there is not so much mist and you can see several exits that open into the unknown.</p>
<p class="salidas"><a href="#b11">East: The crystal bridge</a><br><a href="#b14">South: Small maze</a><br><a href="#b20">North: Oval corridors</a></p>
</div>
<div class="sitio" id="b14"><p><strong>14. Small maze</strong></p>
<p><img src="imagenes/loc_b_14.png" alt="Small maze"></p>
<p>Estás en un laberinto de pequeñas habitaciones entrelazadas.</p>
<p class="trad">You are in a maze of small interlinked rooms.</p>
<p><em>Many exits of the maze lead back to the same place.</em></p>
<p class="salidas"><a href="#b12">North: West side</a><br><a href="#b12">North-east: West side</a><br><a href="#b12">North-west: West side</a><br><a href="#b12">South-east: West side</a><br><a href="#b12">South-west: West side</a><br><a href="#b15">Up: Small maze</a></p>
</div>
<div class="sitio" id="b15"><p><strong>15. Small maze</strong></p>
<p><img src="imagenes/loc_b_15.png" alt="Small maze"></p>
<p>Estás en un pequeño laberinto de habitaciones entrelazadas.</p>
<p class="trad">You are in a small maze of interlinked rooms.</p>
<p class="salidas"><a href="#b14">East: Small maze</a><br><a href="#b54">North-east: The dragon&#x27;s den</a><br><a href="#b14">North-west: Small maze</a><br><a href="#b14">South-east: Small maze</a><br><a href="#b16">South-west: Small maze</a><br><a href="#b14">Up: Small maze</a><br><a href="#b14">Down: Small maze</a></p>
</div>
<div class="sitio" id="b16"><p><strong>16. Small maze</strong></p>
<p><img src="imagenes/loc_b_16.png" alt="Small maze"></p>
<p>Estás en un entrelazado laberinto de habitaciones pequeñas. Hay un agujero en el suelo.</p>
<p class="trad">You are in an interlinked maze of small rooms. There is a hole in the floor.</p>
<p class="salidas"><a href="#b17">West: Small maze</a><br><a href="#b14">North-east: Small maze</a><br><a href="#b15">South-east: Small maze</a><br><a href="#b15">South-west: Small maze</a><br><a href="#b15">Up: Small maze</a><br><a href="#b7">Down: Stone waterfalls</a></p>
</div>
<div class="sitio" id="b17"><p><strong>17. Small maze</strong></p>
<p><img src="imagenes/loc_b_17.png" alt="Small maze"></p>
<p>Estás en un pequeño laberinto de entrelazadas habitaciones.</p>
<p class="trad">You are in a small maze of interlinked rooms.</p>
<p class="salidas"><a href="#b16">North: Small maze</a><br><a href="#b16">South: Small maze</a><br><a href="#b16">West: Small maze</a><br><a href="#b15">Up: Small maze</a><br><a href="#b18">Down: Small maze</a></p>
</div>
<div class="sitio" id="b18"><p><strong>18. Small maze</strong></p>
<p><img src="imagenes/loc_b_18.png" alt="Small maze"></p>
<p>Estás en un laberinto de habitaciones pequeñas entrelazadas.</p>
<p class="trad">You are in a maze of small interlinked rooms.</p>
<p class="salidas"><a href="#b17">North: Small maze</a><br><a href="#b17">South: Small maze</a><br><a href="#b16">East: Small maze</a><br><a href="#b19">North-east: The pirate&#x27;s lair</a><br><a href="#b16">North-west: Small maze</a><br><a href="#b17">South-east: Small maze</a><br><a href="#b16">South-west: Small maze</a></p>
</div>
<div class="sitio" id="b19"><p><strong>19. The pirate&#x27;s lair</strong></p>
<p><img src="imagenes/loc_b_19.png" alt="The pirate&#x27;s lair"></p>
<p>Estás en un entrelazado laberinto de pequeñas habitaciones. Estás en la guarida del pirata cleptómano.</p>
<p class="trad">You are in an interlinked maze of small rooms. You are in the lair of the kleptomaniac pirate.</p>
<p>Here you find: a golden hook.</p>
<p class="salidas"><a href="#b18">North: Small maze</a><br><a href="#b16">East: Small maze</a><br><a href="#b17">West: Small maze</a><br><a href="#b18">North-east: Small maze</a><br><a href="#b18">North-west: Small maze</a><br><a href="#b16">South-east: Small maze</a><br><a href="#b18">South-west: Small maze</a><br><a href="#b17">Up: Small maze</a></p>
</div>
<div class="sitio" id="b20"><p><strong>20. Oval corridors</strong></p>
<p><img src="imagenes/loc_b_20.png" alt="Oval corridors"></p>
<p>Estás en un laberinto de ovales pasillos intercomunicados.</p>
<p class="trad">You are in a maze of oval intercommunicating corridors.</p>
<p class="salidas"><a href="#b21">North: Oval corridors</a><br><a href="#b12">South: West side</a></p>
</div>
<div class="sitio" id="b21"><p><strong>21. Oval corridors</strong></p>
<p><img src="imagenes/loc_b_21.png" alt="Oval corridors"></p>
<p>Estás en un intercomunicado laberinto de pasillos ovales.</p>
<p class="trad">You are in an intercommunicating maze of oval corridors.</p>
<p class="salidas"><a href="#b22">South: Oval corridors</a><br><a href="#b20">Down: Oval corridors</a></p>
</div>
<div class="sitio" id="b22"><p><strong>22. Oval corridors</strong></p>
<p><img src="imagenes/loc_b_22.png" alt="Oval corridors"></p>
<p>Estás en un laberinto de intercomunicados pasillos ovales.</p>
<p class="trad">You are in a maze of intercommunicating oval corridors.</p>
<p class="salidas"><a href="#b21">North: Oval corridors</a><br><a href="#b23">East: Oval corridors</a></p>
</div>
<div class="sitio" id="b23"><p><strong>23. Oval corridors</strong></p>
<p><img src="imagenes/loc_b_23.png" alt="Oval corridors"></p>
<p>Estás en un intercomunicado laberinto de ovales pasillos.</p>
<p class="trad">You are in an intercommunicating maze of oval corridors.</p>
<p class="salidas"><a href="#b22">East: Oval corridors</a><br><a href="#b24">West: Oval corridors</a></p>
</div>
<div class="sitio" id="b24"><p><strong>24. Oval corridors</strong></p>
<p><img src="imagenes/loc_b_24.png" alt="Oval corridors"></p>
<p>Estás en un laberinto de pasillos ovales intercomunicados.</p>
<p class="trad">You are in a maze of oval intercommunicating corridors.</p>
<p class="salidas"><a href="#b23">South: Oval corridors</a><br><a href="#b25">Down: The machine</a></p>
</div>
<div class="sitio" id="b25"><p><strong>25. The machine</strong></p>
<p><img src="imagenes/loc_b_25.png" alt="The machine"></p>
<p>Hay una máquina recarga-pilas con una ranura para meter monedas.</p>
<p class="trad">There is a battery recharging machine with a slot to put coins in.</p>
<p><em>The coin pays for a recharge that never runs out.</em></p>
<p class="salidas"><a href="#b24">Up: Oval corridors</a></p>
</div>
<div class="sitio" id="b38"><p><strong>38. The throne</strong></p>
<p><img src="imagenes/loc_b_38.png" alt="The throne"></p>
<p>El Trono de los Reyes Elfos de las Montañas está en una impresionante habitación. Las paredes están decoradas con varios trofeos y bellos tapices que, aunque algo dañados, aún recuerdan un pasado esplendoroso. Una enorme serpiente te observa.</p>
<p class="trad">The Throne of the Elf Kings of the Mountains is in an impressive room. The walls are decorated with several trophies and beautiful tapestries which, although somewhat damaged, still recall a splendid past. An enormous snake is watching you.</p>
<p>Here you find: a jewel (when the snake leaves).</p>
<p class="salidas"><a href="#b9">Up: Hall of Mists</a><br><a href="#b53">South-west: The secret room</a> <em>(once the bird has scared the snake away)</em><br><a href="#b39">North: The sloping passage</a> <em>(once the bird has scared the snake away)</em></p>
</div>
<div class="sitio" id="b39"><p><strong>39. The sloping passage</strong></p>
<p><img src="imagenes/loc_b_39.png" alt="The sloping passage"></p>
<p>Esta habitación es un bajo pasaje inclinado, su dirección es Norte-Sur y en el rocoso suelo hay un agujero que penetra aún más en las entrañas de la caverna.</p>
<p class="trad">This room is a low sloping passage running North-South, and in the rocky floor there is a hole that goes even deeper into the bowels of the cavern.</p>
<p>Here you find: a titanium bar.</p>
<p class="salidas"><a href="#b38">South: The throne</a><br><a href="#b40">North: The Acoustic Room</a><br><a href="#b60">Down: The Swiss Cheese</a></p>
</div>
<div class="sitio" id="b40"><p><strong>40. The Acoustic Room</strong></p>
<p><img src="imagenes/loc_b_40.png" alt="The Acoustic Room"></p>
<p>Estás en la Sala Acústica, donde convergen todos los sonidos de la inmensa caverna. Cuentan que los Reyes Elfos oían aquí los conciertos ofrecidos por las hadas cantoras. En el pilar central hay, tallado en la roca, un curioso mensaje.</p>
<p class="trad">You are in the Acoustic Room, where all the sounds of the immense cavern meet. They say that the Elf Kings listened here to the concerts given by the singing fairies. On the central pillar there is a curious message carved in the rock.</p>
<p class="salidas"><a href="#b39">South: The sloping passage</a><br><a href="#b41">West: The lookout</a><br><a href="#b91">Recolector: The collector</a><br><a href="#b73">Magia: The magic room</a></p>
</div>
<div class="sitio" id="b41"><p><strong>41. The lookout</strong></p>
<p><img src="imagenes/loc_b_41.png" alt="The lookout"></p>
<p>El mirador tiene una ventana que da al profundo abismo. El fondo se halla cubierto de espesa niebla y al lado opuesto se abre otra ventana hacia una habitación en penumbra, desde la cual te observa una extraña figura. Tambien hay un charco de agua.</p>
<p class="trad">The lookout has a window over the deep abyss. The bottom is covered by thick mist, and on the opposite side another window opens into a room in half-light, from which a strange figure is watching you. There is also a puddle of water.</p>
<p class="salidas"><a href="#b40">East: The Acoustic Room</a></p>
</div>
<div class="sitio" id="b49"><p><strong>49. The sea room</strong></p>
<p><img src="imagenes/loc_b_49.png" alt="The sea room"></p>
<p>En la habitación marina se oye a lo lejos el sonido de las olas del mar y se respira un picante aire salado. Una enorme almeja está anclada firmemente al inclinado suelo.</p>
<p class="trad">In the sea room you can hear the waves in the distance and breathe a sharp salty air. An enormous clam is firmly anchored to the sloping floor.</p>
<p class="salidas"><a href="#b60">South: The Swiss Cheese</a><br><a href="#b50">Down: Sloping corridor</a></p>
</div>
<div class="sitio" id="b50"><p><strong>50. Sloping corridor</strong></p>
<p><img src="imagenes/loc_b_50.png" alt="Sloping corridor"></p>
<p>Estás en un inclinado corredor de cortantes paredes. Por el centro baja una rampa de granito.</p>
<p class="trad">You are in a sloping corridor with sharp walls. A granite ramp goes down the middle.</p>
<p class="salidas"><a href="#b49">Up: The sea room</a><br><a href="#b51">Down: The end of the corridor</a></p>
</div>
<div class="sitio" id="b51"><p><strong>51. The end of the corridor</strong></p>
<p><img src="imagenes/loc_b_51.png" alt="The end of the corridor"></p>
<p>Has llegado al final del corredor inclinado, es un fondo de saco excavado en la roca donde termina la granítica rampa.</p>
<p class="trad">You have reached the end of the sloping corridor: a dead end dug into the rock, where the granite ramp finishes.</p>
<p>Here you find: a big pearl (it rolls down from the clam, with the trident).</p>
<p class="salidas"><a href="#b50">Up: Sloping corridor</a></p>
</div>
<div class="sitio" id="b53"><p><strong>53. The secret room</strong></p>
<p><img src="imagenes/loc_b_53.png" alt="The secret room"></p>
<p>Has encontrado la habitación secreta por donde los reyes Elfos desaparecían hacia sus correrías nocturnas. Hay un agujero en el suelo que te llevará aún mas profundo, hacia los fosos. Huele un poco a caca de dragón.</p>
<p class="trad">You have found the secret room through which the Elf Kings vanished on their night outings. There is a hole in the floor that will take you even deeper, to the pits. It smells a bit of dragon poo.</p>
<p class="salidas"><a href="#b54">West: The dragon&#x27;s den</a><br><a href="#b38">North-east: The throne</a><br><a href="#b66">Down: Two Pits, west</a></p>
</div>
<div class="sitio" id="b54"><p><strong>54. The dragon&#x27;s den</strong></p>
<p><img src="imagenes/loc_b_54.png" alt="The dragon&#x27;s den"></p>
<p>Estás en una fétida madriguera llena de caca de dragón por todos lados. El olor es insoportable, pero del Norte llega una suave brisa húmeda. Frente a tí tienes al bissho más grande que hayas visto jamás.</p>
<p class="trad">You are in a stinking den full of dragon poo everywhere. The smell is unbearable, but a soft damp breeze comes from the North. In front of you is the biggest creatchure you have ever seen.</p>
<p>Here you find: a slightly charred human bone, a Persian carpet (when the dragon leaves).</p>
<p class="salidas"><a href="#b53">East: The secret room</a><br><a href="#b55">North: The mirror</a> <em>(once you have attacked the dragon)</em></p>
</div>
<div class="sitio" id="b55"><p><strong>55. The mirror</strong></p>
<p><img src="imagenes/loc_b_55.png" alt="The mirror"></p>
<p>Una galería muy alta y con humedad que le llega del Norte. Arriba, colgando del techo hay un enorme espejo. En la pared, muy alto y frente al espejo, hay una ventana por la que se ven retazos de vapor ascendiendo. Hay un agujero en el suelo, por el cual se oyen campanitas chinas.</p>
<p class="trad">A very high gallery, with damp coming from the North. Above, hanging from the ceiling, there is an enormous mirror. In the wall, very high and facing the mirror, there is a window where you can see wisps of rising vapour. There is a hole in the floor, through which you hear Chinese bells.</p>
<p class="salidas"><a href="#b54">South: The dragon&#x27;s den</a><br><a href="#b56">North: The lagoon</a><br><a href="#b70">Down: The oriental room</a></p>
</div>
<div class="sitio" id="b56"><p><strong>56. The lagoon</strong></p>
<p><img src="imagenes/loc_b_56.png" alt="The lagoon"></p>
<p>A ésta laguna subterranea formada por el agua del rio del valle venía a beber y tomar baños el dragón cobarde.</p>
<p class="trad">To this underground lagoon, formed by the water of the river of the valley, the cowardly dragon used to come to drink and bathe.</p>
<p class="salidas"><a href="#b55">South: The mirror</a></p>
</div>
<div class="sitio" id="b60"><p><strong>60. The Swiss Cheese</strong></p>
<p><img src="imagenes/loc_b_60.png" alt="The Swiss Cheese"></p>
<p>Estás en la famosa habitación del Queso Suizo, viendo sus paredes perforadas por miles de polimorfos agujeritos y oliendo, muy a pesar tuyo, su fortísimo aroma.</p>
<p class="trad">You are in the famous Swiss Cheese room, looking at its walls pierced by thousands of holes of many shapes and smelling, much to your regret, its very strong aroma.</p>
<p class="salidas"><a href="#b70">North-west: The oriental room</a><br><a href="#b68">East: The soft room</a><br><a href="#b67">West: Two Pits, east</a><br><a href="#b16">South: Small maze</a><br><a href="#b49">North: The sea room</a><br><a href="#b39">Up: The sloping passage</a></p>
</div>
<div class="sitio" id="b64"><p><strong>64. The West Pit</strong></p>
<p><img src="imagenes/loc_b_64.png" alt="The West Pit"></p>
<p>El fondo del Pozo Oeste queda unos 4 mts. por debajo del salón Dos Fosos. En lo alto ves el agujero. En el suelo hay unas semillas de Judías.</p>
<p class="trad">The bottom of the West Pit is about 4 metres below the Two Pits hall. High above you see the hole. On the floor there are some bean seeds.</p>
<p>Here you find: some Indian spices.</p>
<p class="salidas"><a href="#b66">Up: Two Pits, west</a><br><a href="#b78">Up the trunk: The giant&#x27;s room</a> <em>(once the plant has been watered twice)</em></p>
</div>
<div class="sitio" id="b65"><p><strong>65. The East Pit</strong></p>
<p><img src="imagenes/loc_b_65.png" alt="The East Pit"></p>
<p>Estás al lado de un depósito de aceite en el Foso Este.</p>
<p class="trad">You are next to an oil tank in the East Pit.</p>
<p class="salidas"><a href="#b67">Up: Two Pits, east</a></p>
</div>
<div class="sitio" id="b66"><p><strong>66. Two Pits, west</strong></p>
<p><img src="imagenes/loc_b_66.png" alt="Two Pits, west"></p>
<p>La Habitación Dos Fosos es muy grande, estás en el lado Oeste, cerca a uno de los fosos, y ves que la bajada es fácil debido a lo tallado de las paredes de roca.</p>
<p class="trad">The Two Pits Room is very big; you are on the West side, close to one of the pits, and you see that it is easy to go down because the rock walls are carved.</p>
<p class="salidas"><a href="#b64">Down: The West Pit</a><br><a href="#b67">East: Two Pits, east</a><br><a href="#b53">Up: The secret room</a></p>
</div>
<div class="sitio" id="b67"><p><strong>67. Two Pits, east</strong></p>
<p><img src="imagenes/loc_b_67.png" alt="Two Pits, east"></p>
<p>Estás al Este de la Habitación Dos Fosos, al lado de uno de los fosos. La bajada es fácil debido a lo tallado de las paredes de roca. Desde el Este llega un fuerte olor.</p>
<p class="trad">You are at the East of the Two Pits Room, next to one of the pits. It is easy to go down because the rock walls are carved. A strong smell comes from the East.</p>
<p class="salidas"><a href="#b65">Down: The East Pit</a><br><a href="#b60">East: The Swiss Cheese</a><br><a href="#b66">West: Two Pits, west</a></p>
</div>
<div class="sitio" id="b68"><p><strong>68. The soft room</strong></p>
<p><img src="imagenes/loc_b_68.png" alt="The soft room"></p>
<p>La habitación blanda lo es porque una gruesa alfombra cubre el suelo duro de la roca y las paredes están tapizadas por espeso moho.</p>
<p class="trad">The soft room is soft because a thick carpet covers the hard rock floor and the walls are lined with thick mould.</p>
<p>Here you find: a pillow.</p>
<p><em>The pillow keeps the vase from breaking.</em></p>
<p class="salidas"><a href="#b60">West: The Swiss Cheese</a></p>
</div>
<div class="sitio" id="b70"><p><strong>70. The oriental room</strong></p>
<p><img src="imagenes/loc_b_70.png" alt="The oriental room"></p>
<p>La habitación Oliental estal bellamente decolada con finas sedas y pleciosos cuadlos. En el aile oilse el dulce tañido de las campanitas de viento y hasta tu sentilte un poco chinito.</p>
<p class="trad">The Oliental loom is beautifully decolated with fine silks and plecious pictules. In the ail you can heal the sweet tinkle of the wind chimes, and you even feel a little Chinese youlself. (The joke is in the original.)</p>
<p>Here you find: a Chinese vase.</p>
<p class="salidas"><a href="#b72">North-east: The bedchamber</a><br><a href="#b60">South-east: The Swiss Cheese</a><br><a href="#b76">South-west: The ledge</a><br><a href="#b55">Up: The mirror</a></p>
</div>
<div class="sitio" id="b72"><p><strong>72. The bedchamber</strong></p>
<p><img src="imagenes/loc_b_72.png" alt="The bedchamber"></p>
<p>La Alcoba, lugar de retozos de los Reyes. Hoy dia vacía y olvidada. Una misteriosa luz verde sale por un estrecho pasaje al Este.</p>
<p class="trad">The Bedchamber, where the Kings used to frolic. Today it is empty and forgotten. A mysterious green light comes out of a narrow passage to the East.</p>
<p>Here you find: an emerald.</p>
<p class="salidas"><a href="#b70">South-west: The oriental room</a><br><a href="#b73">East: The magic room</a> <em>(carrying nothing, or only the emerald)</em></p>
</div>
<div class="sitio" id="b73"><p><strong>73. The magic room</strong></p>
<p><img src="imagenes/loc_b_73.png" alt="The magic room"></p>
<p>La habitación mágica no necesita luz. Su enorme poder la hace vibrar y carga el aire de eléctricas motitas de energía que dan a la escena un sobrenatural resplandor verde. En el lado Norte hay una puerta hacia la oscuridad.</p>
<p class="trad">The magic room needs no light. Its enormous power makes it vibrate and fills the air with electric specks of energy that give the scene a supernatural green glow. On the North side there is a door into the darkness.</p>
<p class="salidas"><a href="#b77">North: The Black room</a><br><a href="#b77">In: The Black room</a><br><a href="#b40">Magia: The Acoustic Room</a> <em>(without the emerald: it stays here)</em><br><a href="#b72">West: The bedchamber</a> <em>(carrying nothing, or only the emerald)</em></p>
</div>
<div class="sitio" id="b74"><p><strong>74. The bridge, south-west</strong></p>
<p><img src="imagenes/loc_b_74.png" alt="The bridge, south-west"></p>
<p>Estás del lado Suroeste de un abismo cruzado sólo por un destartalado y peligroso puente. De la enorme grieta brotan fétidos gases y se escucha el rugir de las entrañas del volcán. ¡Te bloquea un fornido Troll que ruge: &quot;un tesoro has de dar para poder pasar&quot;!</p>
<p class="trad">You are on the Southwest side of an abyss crossed only by a ramshackle and dangerous bridge. Fetid gases gush from the enormous crack and you hear the roar of the bowels of the volcano. A burly Troll blocks your way, roaring: &quot;a treasure you must pay to go on your way&quot;!</p>
<p class="salidas"><a href="#b76">South: The ledge</a><br><a href="#b75">Cross the bridge: The bridge, north-east</a> <em>(by paying the troll a treasure)</em></p>
</div>
<div class="sitio" id="b75"><p><strong>75. The bridge, north-east</strong></p>
<p><img src="imagenes/loc_b_75.png" alt="The bridge, north-east"></p>
<p>Este es el lado Noreste del abismo. Del Este llegan ráfagas de aire caliente y se escucha el sordo retumbar del magma hirviente. ¡Te bloquea un fornido Troll que ruge: &quot;un tesoro has de dar para poder pasar&quot;!</p>
<p class="trad">This is the Northeast side of the abyss. Gusts of hot air come from the East, and you hear the dull rumble of the boiling magma. A burly Troll blocks your way, roaring: &quot;a treasure you must pay to go on your way&quot;!</p>
<p>Here you find: a silver chain (when you let the bear go).</p>
<p class="salidas"><a href="#b84">East: By the volcano</a><br><a href="#b74">Cross the bridge: The bridge, south-west</a> <em>(after letting the bear go)</em></p>
</div>
<div class="sitio" id="b76"><p><strong>76. The ledge</strong></p>
<p><img src="imagenes/loc_b_76.png" alt="The ledge"></p>
<p>Encima de una cornisa de unos 10 mts. de altura sobre un profundo cortado del que suben extraños vapores. En las paredes de húmeda roca que dan al abismo se encuentran, enfrentadas, dos ventanas.</p>
<p class="trad">On a ledge about 10 metres high over a deep drop from which strange vapours rise. In the walls of damp rock facing the abyss there are two windows, one opposite the other.</p>
<p class="salidas"><a href="#b74">North: The bridge, south-west</a><br><a href="#b70">South: The oriental room</a></p>
</div>
<div class="sitio" id="b77"><p><strong>77. The Black room</strong></p>
<p><img src="imagenes/loc_b_77.png" alt="The Black room"></p>
<p>Hacía años que la luz no rasgaba las espesas tinieblas de la habitación Negra.</p>
<p class="trad">For years no light had torn the thick darkness of the Black room.</p>
<p>Here you find: a platinum pyramid.</p>
<p class="salidas"><a href="#b73">South: The magic room</a><br><a href="#b73">Out: The magic room</a></p>
</div>
<div class="sitio" id="b78"><p><strong>78. The giant&#x27;s room</strong></p>
<p><img src="imagenes/loc_b_78.png" alt="The giant&#x27;s room"></p>
<p>El hacha y el escudo del gigante llenan casi por completo este lugar. En la pared se lee: FEE FIE FOE FOO. Aquí hay una puerta herrumbrosa.</p>
<p class="trad">The giant&#x27;s axe and shield fill this place almost completely. On the wall you read: FEE FIE FOE FOO. There is a rusty door here.</p>
<p>Here you find: a golden egg.</p>
<p class="salidas"><a href="#b64">Down: The West Pit</a><br><a href="#b90">In: The Great Waterfall</a> <em>(with the door oiled and open)</em></p>
</div>
<div class="sitio" id="b84"><p><strong>84. By the volcano</strong></p>
<p><img src="imagenes/loc_b_84.png" alt="By the volcano"></p>
<p>Esta habitación tiene las paredes calientes y combadas hacia dentro por la ardiente presión que soportan. Estamos tan cerca al corazón del furioso volcán que su latir hace temblar toda la estructura. Del techo cae un fino polvillo mezclado con cenizas y de los lados ruedan pequeñas rocas chamuscadas.</p>
<p class="trad">This room has hot walls that bulge inwards under the burning pressure they bear. We are so close to the heart of the furious volcano that its beat makes the whole structure shake. A fine dust mixed with ash falls from the ceiling, and small scorched rocks roll down the sides.</p>
<p class="salidas"><a href="#b88">Down: Before the cage</a><br><a href="#b75">West: The bridge, north-east</a></p>
</div>
<div class="sitio" id="b88"><p><strong>88. Before the cage</strong></p>
<p><img src="imagenes/loc_b_88.png" alt="Before the cage"></p>
<p>Es un húmedo pasadizo inclinado, bastante incómodo y resbaloso que termina frente a una jaula muy fuerte, como para contener a un terrible animal. De hecho, apesta a fiera que marea.</p>
<p class="trad">It is a damp sloping passage, rather awkward and slippery, that ends in front of a very strong cage, fit to hold a terrible animal. In fact, it reeks of wild beast until you feel dizzy.</p>
<p class="salidas"><a href="#b84">Up: By the volcano</a><br><a href="#b89">In: The bear&#x27;s cage</a> <em>(by opening the cage with the key)</em></p>
</div>
<div class="sitio" id="b89"><p><strong>89. The bear&#x27;s cage</strong></p>
<p><img src="imagenes/loc_b_89.png" alt="The bear&#x27;s cage"></p>
<p>Estás dentro de una apestosa y sucia jaula en las profundidades de la caverna. Hoy dia es lo único que resta del antaño bien surtido zoológico subterraneo. ¡Un enorme oso tira con furia de su cadena para darte un abrazo de bienvenida!</p>
<p class="trad">You are inside a stinking, dirty cage in the depths of the cavern. Today it is all that is left of the once well stocked underground zoo. An enormous bear tugs furiously at its chain to give you a welcome hug!</p>
<p class="salidas"><a href="#b88">East: Before the cage</a><br><a href="#b88">Out: Before the cage</a></p>
</div>
<div class="sitio" id="b90"><p><strong>90. The Great Waterfall</strong></p>
<p><img src="imagenes/loc_b_90.png" alt="The Great Waterfall"></p>
<p>Estás en un magnífico lago interior, frente a la espumosa Gran Cascada. En el centro hay un remolino que succiona con avaricia. La luz de tu lámpara crea en el rocío bellos juegos de luz, llegando por momentos a formar un multicolor arcoiris.</p>
<p class="trad">You are in a magnificent inner lake, in front of the foaming Great Waterfall. In the centre there is a whirlpool that sucks greedily. The light of your lamp makes beautiful plays of light in the spray, at times forming a multicoloured rainbow.</p>
<p>Here you find: a sea trident.</p>
<p class="salidas"><a href="#b76">Down: The ledge</a></p>
</div>
<div class="sitio" id="b91"><p><strong>91. The collector</strong></p>
<p><img src="imagenes/loc_b_91.png" alt="The collector"></p>
<p>***RECOLECTOR DE TESOROS***</p>
<p class="trad">*** TREASURE COLLECTOR ***</p>
<p><em>This is where the fourteen treasures go.</em></p>
<p class="salidas"><a href="#b5">Xyzzy: The carved text</a><br><a href="#b40">Recolector: The Acoustic Room</a></p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-b'),m=document.getElementById('mapa-b'),b=document.getElementById('todas-b');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#b"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('b3',false);
})();
</script>

The ones that show the letters AD have no picture of their own: the game puts that one in all of them.

## Those you meet on the way

**The dragon**, in its den:

![the dragon](imagenes/dragon.png)

![the cowardly dragon](imagenes/el_dragon.gif)

**Maluva**, the dwarf with the axe, who turns up around the pits and the sea room:

![Maluva throws his axe](imagenes/maluva.png)

**Death**, the same one in both parts:

![the vulture](imagenes/muerte.png)

**The door of the entrance**, when it lets you out:

![the way out](imagenes/salida.png)
