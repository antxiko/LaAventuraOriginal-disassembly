# Segunda parte: el mapa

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
<div class="mapa" id="mapa-b"><div class="plano" style="width:1672px;height:932px">
<svg width="1672" height="932"><line x1="1590" y1="44" x2="1422" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="44" x2="1254" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="44" x2="1086" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="44" x2="1422" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="44" x2="918" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="44" x2="918" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="160" x2="582" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="160" x2="1254" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="160" x2="750" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="160" x2="414" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="160" x2="582" y2="160" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="160" x2="414" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="160" x2="414" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="160" x2="414" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="392" x2="750" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="392" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="392" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="392" x2="414" y2="276" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="392" x2="1086" y2="44" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="508" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="508" x2="246" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="508" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="246" y1="508" x2="78" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="508" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="508" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="44" x2="246" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="44" x2="78" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="44" x2="78" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="160" x2="78" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="276" x2="78" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="392" x2="918" y2="508" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="392" x2="1254" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="1254" y1="276" x2="1254" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="276" x2="1254" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="160" x2="1086" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="160" x2="1422" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="160" x2="1422" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="624" x2="1254" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="624" x2="1422" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="624" x2="1590" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="508" x2="750" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="508" x2="918" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="508" x2="750" y2="392" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="392" x2="750" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="392" x2="1086" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="740" x2="1086" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="740" x2="1422" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="740" x2="1086" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="740" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="856" x2="918" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="856" x2="750" y2="856" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="856" x2="1086" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="740" x2="1086" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="624" x2="1254" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="624" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="508" x2="1422" y2="508" stroke="#b8862f" stroke-width="3"/><line x1="1422" y1="508" x2="1422" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="582" y2="624" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="624" x2="750" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="856" x2="582" y2="856" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="624" x2="750" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="740" x2="582" y2="740" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="856" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#b3" style="left:1526px;top:14px"><img src="../imagenes/loc_b_03.png" alt="La entrada">3. La entrada</a>
<a href="#b4" style="left:1358px;top:14px"><img src="../imagenes/loc_b_04.png" alt="El pasadizo">4. El pasadizo</a>
<a href="#b5" style="left:1190px;top:14px"><img src="../imagenes/loc_b_05.png" alt="El texto grabado">5. El texto grabado</a>
<a href="#b7" style="left:1022px;top:14px"><img src="../imagenes/loc_b_07.png" alt="Cascadas de piedra">7. Cascadas de piedra</a>
<a href="#b8" style="left:854px;top:14px"><img src="../imagenes/loc_b_08.png" alt="El agujero">8. El agujero</a>
<a href="#b9" style="left:854px;top:130px"><img src="../imagenes/loc_b_09.png" alt="Cámara de las Nieblas">9. Cámara de las Nieblas</a>
<a href="#b10" style="left:686px;top:130px"><img src="../imagenes/loc_b_10.png" alt="La fisura">10. La fisura</a>
<a href="#b11" style="left:518px;top:130px"><img src="../imagenes/loc_b_11.png" alt="El puente de cristal">11. El puente de cristal</a>
<a href="#b12" style="left:350px;top:130px"><img src="../imagenes/loc_b_12.png" alt="Lado oeste">12. Lado oeste</a>
<a href="#b14" style="left:350px;top:246px"><img src="../imagenes/loc_b_14.png" alt="Laberinto pequeño">14. Laberinto pequeño</a>
<a href="#b15" style="left:350px;top:362px"><img src="../imagenes/loc_b_15.png" alt="Laberinto pequeño">15. Laberinto pequeño</a>
<a href="#b16" style="left:518px;top:362px"><img src="../imagenes/loc_b_16.png" alt="Laberinto pequeño">16. Laberinto pequeño</a>
<a href="#b17" style="left:350px;top:478px"><img src="../imagenes/loc_b_17.png" alt="Laberinto pequeño">17. Laberinto pequeño</a>
<a href="#b18" style="left:182px;top:478px"><img src="../imagenes/loc_b_18.png" alt="Laberinto pequeño">18. Laberinto pequeño</a>
<a href="#b19" style="left:14px;top:478px"><img src="../imagenes/loc_b_19.png" alt="La guarida del pirata">19. La guarida del pirata</a>
<a href="#b20" style="left:350px;top:14px"><img src="../imagenes/loc_b_20.png" alt="Pasillos ovales">20. Pasillos ovales</a>
<a href="#b21" style="left:182px;top:14px"><img src="../imagenes/loc_b_21.png" alt="Pasillos ovales">21. Pasillos ovales</a>
<a href="#b22" style="left:14px;top:14px"><img src="../imagenes/loc_b_22.png" alt="Pasillos ovales">22. Pasillos ovales</a>
<a href="#b23" style="left:14px;top:130px"><img src="../imagenes/loc_b_23.png" alt="Pasillos ovales">23. Pasillos ovales</a>
<a href="#b24" style="left:14px;top:246px"><img src="../imagenes/loc_b_24.png" alt="Pasillos ovales">24. Pasillos ovales</a>
<a href="#b25" style="left:14px;top:362px"><img src="../imagenes/loc_b_25.png" alt="La máquina">25. La máquina</a>
<a href="#b38" style="left:1190px;top:362px"><img src="../imagenes/loc_b_38.png" alt="El trono">38. El trono</a>
<a href="#b39" style="left:1190px;top:246px"><img src="../imagenes/loc_b_39.png" alt="El pasaje inclinado">39. El pasaje inclinado</a>
<a href="#b40" style="left:1190px;top:130px"><img src="../imagenes/loc_b_40.png" alt="La Sala Acústica">40. La Sala Acústica</a>
<a href="#b41" style="left:1022px;top:130px"><img src="../imagenes/loc_b_41.png" alt="El mirador">41. El mirador</a>
<a href="#b49" style="left:1190px;top:594px"><img src="../imagenes/loc_b_49.png" alt="La habitación marina">49. La habitación marina</a>
<a href="#b50" style="left:1358px;top:594px"><img src="../imagenes/loc_b_50.png" alt="Corredor inclinado">50. Corredor inclinado</a>
<a href="#b51" style="left:1526px;top:594px"><img src="../imagenes/loc_b_51.png" alt="El fondo del corredor">51. El fondo del corredor</a>
<a href="#b53" style="left:854px;top:478px"><img src="../imagenes/loc_b_53.png" alt="La habitación secreta">53. La habitación secreta</a>
<a href="#b54" style="left:686px;top:478px"><img src="../imagenes/loc_b_54.png" alt="La madriguera del dragón">54. La madriguera del dragón</a>
<a href="#b55" style="left:686px;top:362px"><img src="../imagenes/loc_b_55.png" alt="El espejo">55. El espejo</a>
<a href="#b56" style="left:686px;top:246px"><img src="../imagenes/loc_b_56.png" alt="La laguna">56. La laguna</a>
<a href="#b60" style="left:1190px;top:710px"><img src="../imagenes/loc_b_60.png" alt="El Queso Suizo">60. El Queso Suizo</a>
<a href="#b64" style="left:854px;top:826px"><img src="../imagenes/loc_b_64.png" alt="El Pozo Oeste">64. El Pozo Oeste</a>
<a href="#b65" style="left:1022px;top:826px"><img src="../imagenes/loc_b_65.png" alt="El Foso Este">65. El Foso Este</a>
<a href="#b66" style="left:854px;top:710px"><img src="../imagenes/loc_b_66.png" alt="Dos Fosos, oeste">66. Dos Fosos, oeste</a>
<a href="#b67" style="left:1022px;top:710px"><img src="../imagenes/loc_b_67.png" alt="Dos Fosos, este">67. Dos Fosos, este</a>
<a href="#b68" style="left:1358px;top:710px"><img src="../imagenes/loc_b_68.png" alt="La habitación blanda">68. La habitación blanda</a>
<a href="#b70" style="left:1022px;top:594px"><img src="../imagenes/loc_b_70.png" alt="La habitación oriental">70. La habitación oriental</a>
<a href="#b72" style="left:1190px;top:478px"><img src="../imagenes/loc_b_72.png" alt="La Alcoba">72. La Alcoba</a>
<a href="#b73" style="left:1358px;top:478px"><img src="../imagenes/loc_b_73.png" alt="La habitación mágica">73. La habitación mágica</a>
<a href="#b74" style="left:350px;top:710px"><img src="../imagenes/loc_b_74.png" alt="El puente, suroeste">74. El puente, suroeste</a>
<a href="#b75" style="left:518px;top:594px"><img src="../imagenes/loc_b_75.png" alt="El puente, noreste">75. El puente, noreste</a>
<a href="#b76" style="left:350px;top:826px"><img src="../imagenes/loc_b_76.png" alt="La cornisa">76. La cornisa</a>
<a href="#b77" style="left:1358px;top:362px"><img src="../imagenes/loc_b_77.png" alt="La habitación Negra">77. La habitación Negra</a>
<a href="#b78" style="left:686px;top:826px"><img src="../imagenes/loc_b_78.png" alt="El gigante">78. El gigante</a>
<a href="#b84" style="left:686px;top:594px"><img src="../imagenes/loc_b_84.png" alt="Junto al volcán">84. Junto al volcán</a>
<a href="#b88" style="left:686px;top:710px"><img src="../imagenes/loc_b_88.png" alt="Ante la jaula">88. Ante la jaula</a>
<a href="#b89" style="left:518px;top:710px"><img src="../imagenes/loc_b_89.png" alt="La jaula del oso">89. La jaula del oso</a>
<a href="#b90" style="left:518px;top:826px"><img src="../imagenes/loc_b_90.png" alt="La Gran Cascada">90. La Gran Cascada</a>
<a href="#b91" style="left:1358px;top:130px"><img src="../imagenes/loc_b_91.png" alt="El recolector">91. El recolector</a>
</div></div>
<p><button id="todas-b" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-b">
<div class="sitio" id="b3"><p><strong>3. La entrada</strong></p>
<p><img src="../imagenes/loc_b_03.png" alt="La entrada"></p>
<p>Te encuentras en una pequeña cueva, rodeado de húmedas rocas. Los rayos del sol penetran a través de los barrotes de la cerrada reja. Hacia el Oeste sale un pasadizo bajo y oscuro que se pierde en el misterio.</p>
<p><em>Aquí empieza y acaba la segunda parte.</em></p>
<p class="salidas"><a href="#b4">Oeste: El pasadizo</a><br><a href="#b4">Oeste: El pasadizo</a></p>
</div>
<div class="sitio" id="b4"><p><strong>4. El pasadizo</strong></p>
<p><img src="../imagenes/loc_b_04.png" alt="El pasadizo"></p>
<p>Gateas trabajosamente sobre cantos rodados en un pasadizo muy bajo. El lugar es muy estrecho, con paredes poco trabajadas y llenas de humedad. Todo parece indicar que era una salida de emergencia. Una suave luminosidad te llega del Este.</p>
<p>Aquí hay: una jaula, un canto rodado.</p>
<p class="salidas"><a href="#b3">Este: La entrada</a><br><a href="#b5">Oeste: El texto grabado</a></p>
</div>
<div class="sitio" id="b5"><p><strong>5. El texto grabado</strong></p>
<p><img src="../imagenes/loc_b_05.png" alt="El texto grabado"></p>
<p>El camino de guijarros termina aquí, donde se acumulan todos los desechos arrastrados por el rio. La caverna se hace un poco más amplia y un misterioso cañon continúa hacia el Oeste. Un enigmático texto grabado en la roca rompe la monotonía de la pared.</p>
<p>Aquí hay: una varita mágica.</p>
<p class="salidas"><a href="#b4">Este: El pasadizo</a><br><a href="#b7">Oeste: Cascadas de piedra</a><br><a href="#b91">Xyzzy: El recolector</a></p>
</div>
<div class="sitio" id="b7"><p><strong>7. Cascadas de piedra</strong></p>
<p><img src="../imagenes/loc_b_07.png" alt="Cascadas de piedra"></p>
<p>El cañon se abre formando una espléndida cámara llena de pétreas cascadas doradas adornadas con rojas pinceladas de ferrita. El techo está decorado con bellas estalactitas multiformes. En el centro destaca una enorme y labrada estalagmita que se eleva majestuosa. Un pajarillo revolotea por la estancia.</p>
<p class="salidas"><a href="#b5">Este: El texto grabado</a><br><a href="#b8">Oeste: El agujero</a></p>
</div>
<div class="sitio" id="b8"><p><strong>8. El agujero</strong></p>
<p><img src="../imagenes/loc_b_08.png" alt="El agujero"></p>
<p>El rústico pasaje de escape hacia el Este termina aquí. A tus pies se abre un agujero por el que escapan tenues retazos de tibia niebla.</p>
<p class="salidas"><a href="#b7">Este: Cascadas de piedra</a><br><a href="#b9">Bajar: Cámara de las Nieblas</a></p>
</div>
<div class="sitio" id="b9"><p><strong>9. Cámara de las Nieblas</strong></p>
<p><img src="../imagenes/loc_b_09.png" alt="Cámara de las Nieblas"></p>
<p>El lado Este de la enorme Cámara de las Nieblas está lleno de cúmulos de denso vapor que se deslizan silenciosamente por la estancia dificultando la visión. Hay una nota en la pared y, entre la niebla, distingues una escalera de piedra que baja aún más hacia desconocidas profundidades.</p>
<p>Aquí hay: una pepita de oro (soplando la niebla).</p>
<p class="salidas"><a href="#b11">Oeste: El puente de cristal</a><br><a href="#b8">Subir: El agujero</a><br><a href="#b38">Bajar: El trono</a><br><a href="#b10">Oeste: La fisura</a></p>
</div>
<div class="sitio" id="b10"><p><strong>10. La fisura</strong></p>
<p><img src="../imagenes/loc_b_10.png" alt="La fisura"></p>
<p>Estás junto a una enorme y ancha fisura que parte en dos la cámara. Del abismo salen desagradables ruidos de espesos borboteos y también nace la niebla, muy espesa en ésta zona. El precipicio queda al Oeste.</p>
<p><em>Un paso hacia la fisura y te matas.</em></p>
<p class="salidas"><a href="#b12">Oeste: Lado oeste</a><br><a href="#b9">Este: Cámara de las Nieblas</a><br><a href="#b11">Agitar varita: El puente de cristal</a> <em>(aparece el puente)</em></p>
</div>
<div class="sitio" id="b11"><p><strong>11. El puente de cristal</strong></p>
<p><img src="../imagenes/loc_b_11.png" alt="El puente de cristal"></p>
<p>Sigues junto a la impresionante fisura, pero ahora estás junto a un bellísimo puente de mágico cristal multicolor. El precipicio queda al Oeste.</p>
<p>Aquí hay: un diamante.</p>
<p class="salidas"><a href="#b12">Oeste: Lado oeste</a><br><a href="#b9">Este: Cámara de las Nieblas</a></p>
</div>
<div class="sitio" id="b12"><p><strong>12. Lado oeste</strong></p>
<p><img src="../imagenes/loc_b_12.png" alt="Lado oeste"></p>
<p>Es el lado oeste de la Cámara, aquí no hay tanta niebla y puedes ver varias salidas que se abren hacia los desconocido.</p>
<p class="salidas"><a href="#b11">Este: El puente de cristal</a><br><a href="#b14">Sur: Laberinto pequeño</a><br><a href="#b20">Norte: Pasillos ovales</a></p>
</div>
<div class="sitio" id="b14"><p><strong>14. Laberinto pequeño</strong></p>
<p><img src="../imagenes/loc_b_14.png" alt="Laberinto pequeño"></p>
<p>Estás en un laberinto de pequeñas habitaciones entrelazadas.</p>
<p><em>Muchas salidas del laberinto vuelven al mismo sitio.</em></p>
<p class="salidas"><a href="#b12">Norte: Lado oeste</a><br><a href="#b12">Noreste: Lado oeste</a><br><a href="#b12">Noroeste: Lado oeste</a><br><a href="#b12">Sureste: Lado oeste</a><br><a href="#b12">Suroeste: Lado oeste</a><br><a href="#b15">Subir: Laberinto pequeño</a></p>
</div>
<div class="sitio" id="b15"><p><strong>15. Laberinto pequeño</strong></p>
<p><img src="../imagenes/loc_b_15.png" alt="Laberinto pequeño"></p>
<p>Estás en un pequeño laberinto de habitaciones entrelazadas.</p>
<p class="salidas"><a href="#b14">Este: Laberinto pequeño</a><br><a href="#b54">Noreste: La madriguera del dragón</a><br><a href="#b14">Noroeste: Laberinto pequeño</a><br><a href="#b14">Sureste: Laberinto pequeño</a><br><a href="#b16">Suroeste: Laberinto pequeño</a><br><a href="#b14">Subir: Laberinto pequeño</a><br><a href="#b14">Bajar: Laberinto pequeño</a></p>
</div>
<div class="sitio" id="b16"><p><strong>16. Laberinto pequeño</strong></p>
<p><img src="../imagenes/loc_b_16.png" alt="Laberinto pequeño"></p>
<p>Estás en un entrelazado laberinto de habitaciones pequeñas. Hay un agujero en el suelo.</p>
<p class="salidas"><a href="#b17">Oeste: Laberinto pequeño</a><br><a href="#b14">Noreste: Laberinto pequeño</a><br><a href="#b15">Sureste: Laberinto pequeño</a><br><a href="#b15">Suroeste: Laberinto pequeño</a><br><a href="#b15">Subir: Laberinto pequeño</a><br><a href="#b7">Bajar: Cascadas de piedra</a></p>
</div>
<div class="sitio" id="b17"><p><strong>17. Laberinto pequeño</strong></p>
<p><img src="../imagenes/loc_b_17.png" alt="Laberinto pequeño"></p>
<p>Estás en un pequeño laberinto de entrelazadas habitaciones.</p>
<p class="salidas"><a href="#b16">Norte: Laberinto pequeño</a><br><a href="#b16">Sur: Laberinto pequeño</a><br><a href="#b16">Oeste: Laberinto pequeño</a><br><a href="#b15">Subir: Laberinto pequeño</a><br><a href="#b18">Bajar: Laberinto pequeño</a></p>
</div>
<div class="sitio" id="b18"><p><strong>18. Laberinto pequeño</strong></p>
<p><img src="../imagenes/loc_b_18.png" alt="Laberinto pequeño"></p>
<p>Estás en un laberinto de habitaciones pequeñas entrelazadas.</p>
<p class="salidas"><a href="#b17">Norte: Laberinto pequeño</a><br><a href="#b17">Sur: Laberinto pequeño</a><br><a href="#b16">Este: Laberinto pequeño</a><br><a href="#b19">Noreste: La guarida del pirata</a><br><a href="#b16">Noroeste: Laberinto pequeño</a><br><a href="#b17">Sureste: Laberinto pequeño</a><br><a href="#b16">Suroeste: Laberinto pequeño</a></p>
</div>
<div class="sitio" id="b19"><p><strong>19. La guarida del pirata</strong></p>
<p><img src="../imagenes/loc_b_19.png" alt="La guarida del pirata"></p>
<p>Estás en un entrelazado laberinto de pequeñas habitaciones. Estás en la guarida del pirata cleptómano.</p>
<p>Aquí hay: un garfio de oro.</p>
<p class="salidas"><a href="#b18">Norte: Laberinto pequeño</a><br><a href="#b16">Este: Laberinto pequeño</a><br><a href="#b17">Oeste: Laberinto pequeño</a><br><a href="#b18">Noreste: Laberinto pequeño</a><br><a href="#b18">Noroeste: Laberinto pequeño</a><br><a href="#b16">Sureste: Laberinto pequeño</a><br><a href="#b18">Suroeste: Laberinto pequeño</a><br><a href="#b17">Subir: Laberinto pequeño</a></p>
</div>
<div class="sitio" id="b20"><p><strong>20. Pasillos ovales</strong></p>
<p><img src="../imagenes/loc_b_20.png" alt="Pasillos ovales"></p>
<p>Estás en un laberinto de ovales pasillos intercomunicados.</p>
<p class="salidas"><a href="#b21">Norte: Pasillos ovales</a><br><a href="#b12">Sur: Lado oeste</a></p>
</div>
<div class="sitio" id="b21"><p><strong>21. Pasillos ovales</strong></p>
<p><img src="../imagenes/loc_b_21.png" alt="Pasillos ovales"></p>
<p>Estás en un intercomunicado laberinto de pasillos ovales.</p>
<p class="salidas"><a href="#b22">Sur: Pasillos ovales</a><br><a href="#b20">Bajar: Pasillos ovales</a></p>
</div>
<div class="sitio" id="b22"><p><strong>22. Pasillos ovales</strong></p>
<p><img src="../imagenes/loc_b_22.png" alt="Pasillos ovales"></p>
<p>Estás en un laberinto de intercomunicados pasillos ovales.</p>
<p class="salidas"><a href="#b21">Norte: Pasillos ovales</a><br><a href="#b23">Este: Pasillos ovales</a></p>
</div>
<div class="sitio" id="b23"><p><strong>23. Pasillos ovales</strong></p>
<p><img src="../imagenes/loc_b_23.png" alt="Pasillos ovales"></p>
<p>Estás en un intercomunicado laberinto de ovales pasillos.</p>
<p class="salidas"><a href="#b22">Este: Pasillos ovales</a><br><a href="#b24">Oeste: Pasillos ovales</a></p>
</div>
<div class="sitio" id="b24"><p><strong>24. Pasillos ovales</strong></p>
<p><img src="../imagenes/loc_b_24.png" alt="Pasillos ovales"></p>
<p>Estás en un laberinto de pasillos ovales intercomunicados.</p>
<p class="salidas"><a href="#b23">Sur: Pasillos ovales</a><br><a href="#b25">Bajar: La máquina</a></p>
</div>
<div class="sitio" id="b25"><p><strong>25. La máquina</strong></p>
<p><img src="../imagenes/loc_b_25.png" alt="La máquina"></p>
<p>Hay una máquina recarga-pilas con una ranura para meter monedas.</p>
<p><em>La moneda paga una recarga que ya no se gasta.</em></p>
<p class="salidas"><a href="#b24">Subir: Pasillos ovales</a></p>
</div>
<div class="sitio" id="b38"><p><strong>38. El trono</strong></p>
<p><img src="../imagenes/loc_b_38.png" alt="El trono"></p>
<p>El Trono de los Reyes Elfos de las Montañas está en una impresionante habitación. Las paredes están decoradas con varios trofeos y bellos tapices que, aunque algo dañados, aún recuerdan un pasado esplendoroso. Una enorme serpiente te observa.</p>
<p>Aquí hay: una joya (al irse la serpiente).</p>
<p class="salidas"><a href="#b9">Subir: Cámara de las Nieblas</a><br><a href="#b53">Suroeste: La habitación secreta</a> <em>(cuando el pájaro espanta a la serpiente)</em><br><a href="#b39">Norte: El pasaje inclinado</a> <em>(cuando el pájaro espanta a la serpiente)</em></p>
</div>
<div class="sitio" id="b39"><p><strong>39. El pasaje inclinado</strong></p>
<p><img src="../imagenes/loc_b_39.png" alt="El pasaje inclinado"></p>
<p>Esta habitación es un bajo pasaje inclinado, su dirección es Norte-Sur y en el rocoso suelo hay un agujero que penetra aún más en las entrañas de la caverna.</p>
<p>Aquí hay: una barra de titanio.</p>
<p class="salidas"><a href="#b38">Sur: El trono</a><br><a href="#b40">Norte: La Sala Acústica</a><br><a href="#b60">Bajar: El Queso Suizo</a></p>
</div>
<div class="sitio" id="b40"><p><strong>40. La Sala Acústica</strong></p>
<p><img src="../imagenes/loc_b_40.png" alt="La Sala Acústica"></p>
<p>Estás en la Sala Acústica, donde convergen todos los sonidos de la inmensa caverna. Cuentan que los Reyes Elfos oían aquí los conciertos ofrecidos por las hadas cantoras. En el pilar central hay, tallado en la roca, un curioso mensaje.</p>
<p class="salidas"><a href="#b39">Sur: El pasaje inclinado</a><br><a href="#b41">Oeste: El mirador</a><br><a href="#b91">Recolector: El recolector</a><br><a href="#b73">Magia: La habitación mágica</a></p>
</div>
<div class="sitio" id="b41"><p><strong>41. El mirador</strong></p>
<p><img src="../imagenes/loc_b_41.png" alt="El mirador"></p>
<p>El mirador tiene una ventana que da al profundo abismo. El fondo se halla cubierto de espesa niebla y al lado opuesto se abre otra ventana hacia una habitación en penumbra, desde la cual te observa una extraña figura. Tambien hay un charco de agua.</p>
<p class="salidas"><a href="#b40">Este: La Sala Acústica</a></p>
</div>
<div class="sitio" id="b49"><p><strong>49. La habitación marina</strong></p>
<p><img src="../imagenes/loc_b_49.png" alt="La habitación marina"></p>
<p>En la habitación marina se oye a lo lejos el sonido de las olas del mar y se respira un picante aire salado. Una enorme almeja está anclada firmemente al inclinado suelo.</p>
<p class="salidas"><a href="#b60">Sur: El Queso Suizo</a><br><a href="#b50">Bajar: Corredor inclinado</a></p>
</div>
<div class="sitio" id="b50"><p><strong>50. Corredor inclinado</strong></p>
<p><img src="../imagenes/loc_b_50.png" alt="Corredor inclinado"></p>
<p>Estás en un inclinado corredor de cortantes paredes. Por el centro baja una rampa de granito.</p>
<p class="salidas"><a href="#b49">Subir: La habitación marina</a><br><a href="#b51">Bajar: El fondo del corredor</a></p>
</div>
<div class="sitio" id="b51"><p><strong>51. El fondo del corredor</strong></p>
<p><img src="../imagenes/loc_b_51.png" alt="El fondo del corredor"></p>
<p>Has llegado al final del corredor inclinado, es un fondo de saco excavado en la roca donde termina la granítica rampa.</p>
<p>Aquí hay: una gran perla (rueda desde la almeja, con el tridente).</p>
<p class="salidas"><a href="#b50">Subir: Corredor inclinado</a></p>
</div>
<div class="sitio" id="b53"><p><strong>53. La habitación secreta</strong></p>
<p><img src="../imagenes/loc_b_53.png" alt="La habitación secreta"></p>
<p>Has encontrado la habitación secreta por donde los reyes Elfos desaparecían hacia sus correrías nocturnas. Hay un agujero en el suelo que te llevará aún mas profundo, hacia los fosos. Huele un poco a caca de dragón.</p>
<p class="salidas"><a href="#b54">Oeste: La madriguera del dragón</a><br><a href="#b38">Noreste: El trono</a><br><a href="#b66">Bajar: Dos Fosos, oeste</a></p>
</div>
<div class="sitio" id="b54"><p><strong>54. La madriguera del dragón</strong></p>
<p><img src="../imagenes/loc_b_54.png" alt="La madriguera del dragón"></p>
<p>Estás en una fétida madriguera llena de caca de dragón por todos lados. El olor es insoportable, pero del Norte llega una suave brisa húmeda. Frente a tí tienes al bissho más grande que hayas visto jamás.</p>
<p>Aquí hay: un hueso humano algo chamuscado, una alfombra persa (al irse el dragón).</p>
<p class="salidas"><a href="#b53">Este: La habitación secreta</a><br><a href="#b55">Norte: El espejo</a> <em>(cuando atacas al dragón)</em></p>
</div>
<div class="sitio" id="b55"><p><strong>55. El espejo</strong></p>
<p><img src="../imagenes/loc_b_55.png" alt="El espejo"></p>
<p>Una galería muy alta y con humedad que le llega del Norte. Arriba, colgando del techo hay un enorme espejo. En la pared, muy alto y frente al espejo, hay una ventana por la que se ven retazos de vapor ascendiendo. Hay un agujero en el suelo, por el cual se oyen campanitas chinas.</p>
<p class="salidas"><a href="#b54">Sur: La madriguera del dragón</a><br><a href="#b56">Norte: La laguna</a><br><a href="#b70">Bajar: La habitación oriental</a></p>
</div>
<div class="sitio" id="b56"><p><strong>56. La laguna</strong></p>
<p><img src="../imagenes/loc_b_56.png" alt="La laguna"></p>
<p>A ésta laguna subterranea formada por el agua del rio del valle venía a beber y tomar baños el dragón cobarde.</p>
<p class="salidas"><a href="#b55">Sur: El espejo</a></p>
</div>
<div class="sitio" id="b60"><p><strong>60. El Queso Suizo</strong></p>
<p><img src="../imagenes/loc_b_60.png" alt="El Queso Suizo"></p>
<p>Estás en la famosa habitación del Queso Suizo, viendo sus paredes perforadas por miles de polimorfos agujeritos y oliendo, muy a pesar tuyo, su fortísimo aroma.</p>
<p class="salidas"><a href="#b70">Noroeste: La habitación oriental</a><br><a href="#b68">Este: La habitación blanda</a><br><a href="#b67">Oeste: Dos Fosos, este</a><br><a href="#b16">Sur: Laberinto pequeño</a><br><a href="#b49">Norte: La habitación marina</a><br><a href="#b39">Subir: El pasaje inclinado</a></p>
</div>
<div class="sitio" id="b64"><p><strong>64. El Pozo Oeste</strong></p>
<p><img src="../imagenes/loc_b_64.png" alt="El Pozo Oeste"></p>
<p>El fondo del Pozo Oeste queda unos 4 mts. por debajo del salón Dos Fosos. En lo alto ves el agujero. En el suelo hay unas semillas de Judías.</p>
<p>Aquí hay: unas especias indias.</p>
<p class="salidas"><a href="#b66">Subir: Dos Fosos, oeste</a><br><a href="#b78">Subir por el tronco: El gigante</a> <em>(con la planta regada dos veces)</em></p>
</div>
<div class="sitio" id="b65"><p><strong>65. El Foso Este</strong></p>
<p><img src="../imagenes/loc_b_65.png" alt="El Foso Este"></p>
<p>Estás al lado de un depósito de aceite en el Foso Este.</p>
<p class="salidas"><a href="#b67">Subir: Dos Fosos, este</a></p>
</div>
<div class="sitio" id="b66"><p><strong>66. Dos Fosos, oeste</strong></p>
<p><img src="../imagenes/loc_b_66.png" alt="Dos Fosos, oeste"></p>
<p>La Habitación Dos Fosos es muy grande, estás en el lado Oeste, cerca a uno de los fosos, y ves que la bajada es fácil debido a lo tallado de las paredes de roca.</p>
<p class="salidas"><a href="#b64">Bajar: El Pozo Oeste</a><br><a href="#b67">Este: Dos Fosos, este</a><br><a href="#b53">Subir: La habitación secreta</a></p>
</div>
<div class="sitio" id="b67"><p><strong>67. Dos Fosos, este</strong></p>
<p><img src="../imagenes/loc_b_67.png" alt="Dos Fosos, este"></p>
<p>Estás al Este de la Habitación Dos Fosos, al lado de uno de los fosos. La bajada es fácil debido a lo tallado de las paredes de roca. Desde el Este llega un fuerte olor.</p>
<p class="salidas"><a href="#b65">Bajar: El Foso Este</a><br><a href="#b60">Este: El Queso Suizo</a><br><a href="#b66">Oeste: Dos Fosos, oeste</a></p>
</div>
<div class="sitio" id="b68"><p><strong>68. La habitación blanda</strong></p>
<p><img src="../imagenes/loc_b_68.png" alt="La habitación blanda"></p>
<p>La habitación blanda lo es porque una gruesa alfombra cubre el suelo duro de la roca y las paredes están tapizadas por espeso moho.</p>
<p>Aquí hay: una almohada.</p>
<p><em>La almohada sirve para que el jarrón no se rompa.</em></p>
<p class="salidas"><a href="#b60">Oeste: El Queso Suizo</a></p>
</div>
<div class="sitio" id="b70"><p><strong>70. La habitación oriental</strong></p>
<p><img src="../imagenes/loc_b_70.png" alt="La habitación oriental"></p>
<p>La habitación Oliental estal bellamente decolada con finas sedas y pleciosos cuadlos. En el aile oilse el dulce tañido de las campanitas de viento y hasta tu sentilte un poco chinito.</p>
<p>Aquí hay: un jarrón chino.</p>
<p class="salidas"><a href="#b72">Noreste: La Alcoba</a><br><a href="#b60">Sureste: El Queso Suizo</a><br><a href="#b76">Suroeste: La cornisa</a><br><a href="#b55">Subir: El espejo</a></p>
</div>
<div class="sitio" id="b72"><p><strong>72. La Alcoba</strong></p>
<p><img src="../imagenes/loc_b_72.png" alt="La Alcoba"></p>
<p>La Alcoba, lugar de retozos de los Reyes. Hoy dia vacía y olvidada. Una misteriosa luz verde sale por un estrecho pasaje al Este.</p>
<p>Aquí hay: una esmeralda.</p>
<p class="salidas"><a href="#b70">Suroeste: La habitación oriental</a><br><a href="#b73">Este: La habitación mágica</a> <em>(sin llevar nada, o solo la esmeralda)</em></p>
</div>
<div class="sitio" id="b73"><p><strong>73. La habitación mágica</strong></p>
<p><img src="../imagenes/loc_b_73.png" alt="La habitación mágica"></p>
<p>La habitación mágica no necesita luz. Su enorme poder la hace vibrar y carga el aire de eléctricas motitas de energía que dan a la escena un sobrenatural resplandor verde. En el lado Norte hay una puerta hacia la oscuridad.</p>
<p class="salidas"><a href="#b77">Norte: La habitación Negra</a><br><a href="#b77">Entrar: La habitación Negra</a><br><a href="#b40">Magia: La Sala Acústica</a> <em>(sin la esmeralda: se queda aquí)</em><br><a href="#b72">Oeste: La Alcoba</a> <em>(sin llevar nada, o solo la esmeralda)</em></p>
</div>
<div class="sitio" id="b74"><p><strong>74. El puente, suroeste</strong></p>
<p><img src="../imagenes/loc_b_74.png" alt="El puente, suroeste"></p>
<p>Estás del lado Suroeste de un abismo cruzado sólo por un destartalado y peligroso puente. De la enorme grieta brotan fétidos gases y se escucha el rugir de las entrañas del volcán. ¡Te bloquea un fornido Troll que ruge: &quot;un tesoro has de dar para poder pasar&quot;!</p>
<p class="salidas"><a href="#b76">Sur: La cornisa</a><br><a href="#b75">Cruzar el puente: El puente, noreste</a> <em>(pagando un tesoro al troll)</em></p>
</div>
<div class="sitio" id="b75"><p><strong>75. El puente, noreste</strong></p>
<p><img src="../imagenes/loc_b_75.png" alt="El puente, noreste"></p>
<p>Este es el lado Noreste del abismo. Del Este llegan ráfagas de aire caliente y se escucha el sordo retumbar del magma hirviente. ¡Te bloquea un fornido Troll que ruge: &quot;un tesoro has de dar para poder pasar&quot;!</p>
<p>Aquí hay: una cadena de plata (al soltar al oso).</p>
<p class="salidas"><a href="#b84">Este: Junto al volcán</a><br><a href="#b74">Cruzar el puente: El puente, suroeste</a> <em>(soltando antes al oso)</em></p>
</div>
<div class="sitio" id="b76"><p><strong>76. La cornisa</strong></p>
<p><img src="../imagenes/loc_b_76.png" alt="La cornisa"></p>
<p>Encima de una cornisa de unos 10 mts. de altura sobre un profundo cortado del que suben extraños vapores. En las paredes de húmeda roca que dan al abismo se encuentran, enfrentadas, dos ventanas.</p>
<p class="salidas"><a href="#b74">Norte: El puente, suroeste</a><br><a href="#b70">Sur: La habitación oriental</a></p>
</div>
<div class="sitio" id="b77"><p><strong>77. La habitación Negra</strong></p>
<p><img src="../imagenes/loc_b_77.png" alt="La habitación Negra"></p>
<p>Hacía años que la luz no rasgaba las espesas tinieblas de la habitación Negra.</p>
<p>Aquí hay: una pirámide de platino.</p>
<p class="salidas"><a href="#b73">Sur: La habitación mágica</a><br><a href="#b73">Salir: La habitación mágica</a></p>
</div>
<div class="sitio" id="b78"><p><strong>78. El gigante</strong></p>
<p><img src="../imagenes/loc_b_78.png" alt="El gigante"></p>
<p>El hacha y el escudo del gigante llenan casi por completo este lugar. En la pared se lee: FEE FIE FOE FOO. Aquí hay una puerta herrumbrosa.</p>
<p>Aquí hay: un huevo de oro.</p>
<p class="salidas"><a href="#b64">Bajar: El Pozo Oeste</a><br><a href="#b90">Entrar: La Gran Cascada</a> <em>(con la puerta aceitada y abierta)</em></p>
</div>
<div class="sitio" id="b84"><p><strong>84. Junto al volcán</strong></p>
<p><img src="../imagenes/loc_b_84.png" alt="Junto al volcán"></p>
<p>Esta habitación tiene las paredes calientes y combadas hacia dentro por la ardiente presión que soportan. Estamos tan cerca al corazón del furioso volcán que su latir hace temblar toda la estructura. Del techo cae un fino polvillo mezclado con cenizas y de los lados ruedan pequeñas rocas chamuscadas.</p>
<p class="salidas"><a href="#b88">Bajar: Ante la jaula</a><br><a href="#b75">Oeste: El puente, noreste</a></p>
</div>
<div class="sitio" id="b88"><p><strong>88. Ante la jaula</strong></p>
<p><img src="../imagenes/loc_b_88.png" alt="Ante la jaula"></p>
<p>Es un húmedo pasadizo inclinado, bastante incómodo y resbaloso que termina frente a una jaula muy fuerte, como para contener a un terrible animal. De hecho, apesta a fiera que marea.</p>
<p class="salidas"><a href="#b84">Subir: Junto al volcán</a><br><a href="#b89">Entrar: La jaula del oso</a> <em>(abriendo la jaula con la llave)</em></p>
</div>
<div class="sitio" id="b89"><p><strong>89. La jaula del oso</strong></p>
<p><img src="../imagenes/loc_b_89.png" alt="La jaula del oso"></p>
<p>Estás dentro de una apestosa y sucia jaula en las profundidades de la caverna. Hoy dia es lo único que resta del antaño bien surtido zoológico subterraneo. ¡Un enorme oso tira con furia de su cadena para darte un abrazo de bienvenida!</p>
<p class="salidas"><a href="#b88">Este: Ante la jaula</a><br><a href="#b88">Salir: Ante la jaula</a></p>
</div>
<div class="sitio" id="b90"><p><strong>90. La Gran Cascada</strong></p>
<p><img src="../imagenes/loc_b_90.png" alt="La Gran Cascada"></p>
<p>Estás en un magnífico lago interior, frente a la espumosa Gran Cascada. En el centro hay un remolino que succiona con avaricia. La luz de tu lámpara crea en el rocío bellos juegos de luz, llegando por momentos a formar un multicolor arcoiris.</p>
<p>Aquí hay: un tridente marino.</p>
<p class="salidas"><a href="#b76">Bajar: La cornisa</a></p>
</div>
<div class="sitio" id="b91"><p><strong>91. El recolector</strong></p>
<p><img src="../imagenes/loc_b_91.png" alt="El recolector"></p>
<p>***RECOLECTOR DE TESOROS***</p>
<p><em>Aquí se dejan los catorce tesoros.</em></p>
<p class="salidas"><a href="#b5">Xyzzy: El texto grabado</a><br><a href="#b40">Recolector: La Sala Acústica</a></p>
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

Las que enseñan el rótulo AD no tienen dibujo propio: el juego pone ese en todas ellas.

## Los que salen a tu paso

**El dragón**, en su madriguera:

![el dragón](../imagenes/dragon.png)

![el dragón cobarde](../imagenes/el_dragon.gif)

**Maluva**, el enano del hacha, que aparece por los fosos y la zona del mar:

![Maluva tira su hacha](../imagenes/maluva.png)

**La muerte**, que en las dos partes es la misma:

![el buitre](../imagenes/muerte.png)

**La puerta de la entrada**, cuando te deja salir:

![la salida](../imagenes/salida.png)
