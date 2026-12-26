#!/usr/bin/env python3
"""Los datos del mapa de cada parte: los textos y las salidas salen de la cinta (tools/aventura.py); los nombres cortos, la traduccion, el sitio en el plano
y lo que hay que hacer para pasar, de aqui. Uso: mapa.py a|b"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura as A  # noqa: E402
import modulos  # noqa: E402

POR = {"N": ("norte", "north"), "S": ("sur", "south"), "E": ("este", "east"), "O": ("oeste", "west"), "NE": ("noreste", "north-east"), "NO": ("noroeste", "north-west"),
       "SE": ("sureste", "south-east"), "SO": ("suroeste", "south-west"), "ARRIB": ("subir", "up"), "ABAJO": ("bajar", "down"), "ENTRA": ("entrar", "in"), "SALGO": ("salir", "out")}
BOSQUE = ("This part of the forest is very thick, the trees keep you from getting your bearings and they all look much alike. You wander through the undergrowth looking for your way, but you soon realise you are "
          "a little bit lost.")
# localidad: (x, y, nombre, name, traduccion)
A_ = {
    3: (1, 2, "La cabaña", "The cabin", "You are right on the border between the arid lands of the North and the damp, wooded area of the South. Very close to the East there is a brick cabin surrounded by a leafy forest. A shallow river flows South."),
    4: (1, 1, "Campo abierto", "Open country", "In open country, surrounded by sparse vegetation. A path leads to the cabin, and from the East comes a stink of sulphur."),
    5: (2, 1, "Zona árida", "Arid land", "This is a very arid area where only thorny weeds grow. The sulphurous fragrance is starting to bother you."),
    6: (3, 1, "La lava", "The lava", "You are on ground carpeted with lava spewed by the active volcano to the north. To the South there is a little hill that rises gently."),
    7: (4, 1, "Rocas partidas", "Broken rocks", "In this place the landscape is amazing, full of eroded and broken rocks, silent witnesses of earlier eruptions of the furious volcano in the North."),
    8: (3, 2, "La colina", "The hill", "From the hill you gaze at the fierce spectacle of fire, smoke and ash made by the volcano. To the West, far away and surrounded by thick forest, you can see a little house. A path leads East, and to the South lies the forest, behind which you see a strange spiral tower surrounded by clouds."),
    9: (4, 2, "El precipicio", "The precipice", "Careful! You are at the edge of the precipice where jealous dwarfs used to kill themselves long ago. Here end (apart from unbridled passions) both the path from the West and the road from the North."),
    10: (2, 2, "Dentro de la cabaña", "Inside the cabin", "You are in a pretty filthy room. The peeling walls and the broken floor show that it was abandoned long ago. You see the dark mouth of a well, with a rusty ladder going down."),
    11: (2, 3, "El fondo del pozo", "The bottom of the well", "Yuck! The bottom of the well is almost dry (luckily for you, nosy parker). Only a few smelly puddles of stagnant water are left. The narrow mouldy walls and the enormous silence leave you with no company but the racing beat of your heart."),
    12: (4, 0, "El volcán", "The volcano", "The heat coming off the bubbling lava is stifling. An enormous plume of ash floats lazily up from the burning magma, leaving an awful stink. Rashly, you are playing the fool on the dangerous edge of the volcano, next to a dwarf who is raging with bitterness."),
    13: (3, 3, "El bosque", "The forest", BOSQUE),
    14: (4, 3, "El bosque", "The forest", BOSQUE),
    15: (3, 4, "El bosque", "The forest", BOSQUE),
    16: (4, 4, "El gran árbol", "The great tree", "You are deep in the forest, surrounded by thick vegetation and next to an enormous tree with torn branches that reach the ground."),
    17: (5, 4, "En el árbol", "Up the tree", "Now you are sitting among the branches of the enormous tree. You have a splendid view of the whole region. To the North is that show-off of a volcano. The little house is surrounded by forest. To the West a deep valley runs from north to south. Far away to the South rises the mysterious spiral. To the East there is only void and clouds. The sun makes something shine on a branch."),
    18: (2, 5, "El merendero", "The picnic area", "This is where the dwarfs had their picnics (although gossips say they were real orgies). There are several chairs by a table and a tree with a curious sign."),
    19: (3, 5, "El bosquecillo", "The grove", "This is a very pleasant grove on the East side of the valley. You hear the murmur of running water nearby."),
    20: (3, 6, "Bosque cerrado", "Thick wood", "Here the forest is quite thick, with trees everywhere."),
    21: (3, 7, "La rampa", "The ramp", "You are at the start of a wonderful man-made ramp built in the middle of the forest, nobody knows how many years ago or by whom."),
    22: (3, 8, "La rampa", "The ramp", "You are still on the man-made ramp built in the middle of the forest. In front of you is the base of a strange but very beautiful structure."),
    23: (3, 9, "La espiral", "The spiral", "The ramp leads you to a majestic clearing. Before you rises the spiral, polished, shining and above all impressive. Behind it the ground drops away sharply."),
    24: (1, 5, "El valle", "The valley", "You are at the start of the valley, beside a cheerful brook that plays over its rocky bed on its way South. There is forest on both sides."),
    25: (1, 6, "El valle se estrecha", "The valley narrows", "The valley gets narrower and deeper. The brook carries less and less water, and is not so cheerful now, because little by little it seeps away through the many cracks in the rocky bed."),
    26: (1, 7, "La entrada", "The entrance", "You are in a hollow 7 metres deep. The valley narrows to the South. There is a strong metal gate closed with a padlock. Behind it you can see a mysterious entrance to the depths."),
    28: (1, 8, "El gran cortado", "The great cliff", "The canyon opens into what used to be a waterfall and today is only a rocky precipice. An enormous cliff splits the landscape from east to west, and from your height of 500 metres you have a wonderful view of the lands of the South. From the North the wind comes through the rocky gorge."),
}
B_ = {
    3: (9, 0, "La entrada", "The entrance", "You are in a small cave, surrounded by damp rock. The rays of the sun come in through the bars of the closed gate. To the West a low, dark passage leads off into the mystery."),
    4: (8, 0, "El pasadizo", "The passage", "You crawl with difficulty over pebbles in a very low passage. The place is very narrow, with roughly cut walls full of damp. Everything suggests that it was an emergency exit. A soft light reaches you from the East."),
    5: (7, 0, "El texto grabado", "The carved text", "The pebble path ends here, where all the rubbish dragged along by the river piles up. The cavern gets a little wider and a mysterious canyon goes on to the West. An enigmatic text carved in the rock breaks the monotony of the wall."),
    7: (6, 0, "Cascadas de piedra", "Stone waterfalls", "The canyon opens into a splendid chamber full of golden stone waterfalls decorated with red touches of ferrite. The ceiling is decorated with beautiful stalactites of many shapes. In the centre stands an enormous carved stalagmite that rises majestically. A little bird flutters about the room."),
    8: (5, 0, "El agujero", "The hole", "The rustic escape passage to the East ends here. At your feet opens a hole through which faint wisps of warm mist escape."),
    9: (5, 1, "Cámara de las Nieblas", "Hall of Mists", "The East side of the enormous Hall of Mists is full of banks of thick vapour that slide silently through the room, making it hard to see. There is a note on the wall and, through the mist, you make out a stone staircase that goes down even further into unknown depths."),
    10: (4, 1, "La fisura", "The fissure", "You are beside an enormous wide fissure that splits the chamber in two. Unpleasant noises of thick bubbling come from the abyss, and it is also where the mist, very thick here, is born. The precipice is to the West."),
    11: (3, 1, "El puente de cristal", "The crystal bridge", "You are still beside the impressive fissure, but now you are next to a very beautiful bridge of magical multicoloured crystal. The precipice is to the West."),
    12: (2, 1, "Lado oeste", "West side", "It is the west side of the Hall; here there is not so much mist and you can see several exits that open into the unknown."),
    14: (2, 2, "Laberinto pequeño", "Small maze", "You are in a maze of small interlinked rooms."),
    15: (2, 3, "Laberinto pequeño", "Small maze", "You are in a small maze of interlinked rooms."),
    16: (3, 3, "Laberinto pequeño", "Small maze", "You are in an interlinked maze of small rooms. There is a hole in the floor."),
    17: (2, 4, "Laberinto pequeño", "Small maze", "You are in a small maze of interlinked rooms."),
    18: (1, 4, "Laberinto pequeño", "Small maze", "You are in a maze of small interlinked rooms."),
    19: (0, 4, "La guarida del pirata", "The pirate's lair", "You are in an interlinked maze of small rooms. You are in the lair of the kleptomaniac pirate."),
    20: (2, 0, "Pasillos ovales", "Oval corridors", "You are in a maze of oval intercommunicating corridors."),
    21: (1, 0, "Pasillos ovales", "Oval corridors", "You are in an intercommunicating maze of oval corridors."),
    22: (0, 0, "Pasillos ovales", "Oval corridors", "You are in a maze of intercommunicating oval corridors."),
    23: (0, 1, "Pasillos ovales", "Oval corridors", "You are in an intercommunicating maze of oval corridors."),
    24: (0, 2, "Pasillos ovales", "Oval corridors", "You are in a maze of oval intercommunicating corridors."),
    25: (0, 3, "La máquina", "The machine", "There is a battery recharging machine with a slot to put coins in."),
    38: (7, 3, "El trono", "The throne", "The Throne of the Elf Kings of the Mountains is in an impressive room. The walls are decorated with several trophies and beautiful tapestries which, although somewhat damaged, still recall a splendid past. An enormous snake is watching you."),
    39: (7, 2, "El pasaje inclinado", "The sloping passage", "This room is a low sloping passage running North-South, and in the rocky floor there is a hole that goes even deeper into the bowels of the cavern."),
    40: (7, 1, "La Sala Acústica", "The Acoustic Room", "You are in the Acoustic Room, where all the sounds of the immense cavern meet. They say that the Elf Kings listened here to the concerts given by the singing fairies. On the central pillar there is a curious message carved in the rock."),
    41: (6, 1, "El mirador", "The lookout", "The lookout has a window over the deep abyss. The bottom is covered by thick mist, and on the opposite side another window opens into a room in half-light, from which a strange figure is watching you. There is also a puddle of water."),
    49: (7, 5, "La habitación marina", "The sea room", "In the sea room you can hear the waves in the distance and breathe a sharp salty air. An enormous clam is firmly anchored to the sloping floor."),
    50: (8, 5, "Corredor inclinado", "Sloping corridor", "You are in a sloping corridor with sharp walls. A granite ramp goes down the middle."),
    51: (9, 5, "El fondo del corredor", "The end of the corridor", "You have reached the end of the sloping corridor: a dead end dug into the rock, where the granite ramp finishes."),
    53: (5, 4, "La habitación secreta", "The secret room", "You have found the secret room through which the Elf Kings vanished on their night outings. There is a hole in the floor that will take you even deeper, to the pits. It smells a bit of dragon poo."),
    54: (4, 4, "La madriguera del dragón", "The dragon's den", "You are in a stinking den full of dragon poo everywhere. The smell is unbearable, but a soft damp breeze comes from the North. In front of you is the biggest creatchure you have ever seen."),
    55: (4, 3, "El espejo", "The mirror", "A very high gallery, with damp coming from the North. Above, hanging from the ceiling, there is an enormous mirror. In the wall, very high and facing the mirror, there is a window where you can see wisps of rising vapour. There is a hole in the floor, through which you hear Chinese bells."),
    56: (4, 2, "La laguna", "The lagoon", "To this underground lagoon, formed by the water of the river of the valley, the cowardly dragon used to come to drink and bathe."),
    60: (7, 6, "El Queso Suizo", "The Swiss Cheese", "You are in the famous Swiss Cheese room, looking at its walls pierced by thousands of holes of many shapes and smelling, much to your regret, its very strong aroma."),
    64: (5, 7, "El Pozo Oeste", "The West Pit", "The bottom of the West Pit is about 4 metres below the Two Pits hall. High above you see the hole. On the floor there are some bean seeds."),
    65: (6, 7, "El Foso Este", "The East Pit", "You are next to an oil tank in the East Pit."),
    66: (5, 6, "Dos Fosos, oeste", "Two Pits, west", "The Two Pits Room is very big; you are on the West side, close to one of the pits, and you see that it is easy to go down because the rock walls are carved."),
    67: (6, 6, "Dos Fosos, este", "Two Pits, east", "You are at the East of the Two Pits Room, next to one of the pits. It is easy to go down because the rock walls are carved. A strong smell comes from the East."),
    68: (8, 6, "La habitación blanda", "The soft room", "The soft room is soft because a thick carpet covers the hard rock floor and the walls are lined with thick mould."),
    70: (6, 5, "La habitación oriental", "The oriental room", "The Oliental loom is beautifully decolated with fine silks and plecious pictules. In the ail you can heal the sweet tinkle of the wind chimes, and you even feel a little Chinese youlself. (The joke is in the original.)"),
    72: (7, 4, "La Alcoba", "The bedchamber", "The Bedchamber, where the Kings used to frolic. Today it is empty and forgotten. A mysterious green light comes out of a narrow passage to the East."),
    73: (8, 4, "La habitación mágica", "The magic room", "The magic room needs no light. Its enormous power makes it vibrate and fills the air with electric specks of energy that give the scene a supernatural green glow. On the North side there is a door into the darkness."),
    74: (2, 6, "El puente, suroeste", "The bridge, south-west", "You are on the Southwest side of an abyss crossed only by a ramshackle and dangerous bridge. Fetid gases gush from the enormous crack and you hear the roar of the bowels of the volcano. A burly Troll blocks your way, roaring: \"a treasure you must pay to go on your way\"!"),
    75: (3, 5, "El puente, noreste", "The bridge, north-east", "This is the Northeast side of the abyss. Gusts of hot air come from the East, and you hear the dull rumble of the boiling magma. A burly Troll blocks your way, roaring: \"a treasure you must pay to go on your way\"!"),
    76: (2, 7, "La cornisa", "The ledge", "On a ledge about 10 metres high over a deep drop from which strange vapours rise. In the walls of damp rock facing the abyss there are two windows, one opposite the other."),
    77: (8, 3, "La habitación Negra", "The Black room", "For years no light had torn the thick darkness of the Black room."),
    78: (4, 7, "El gigante", "The giant's room", "The giant's axe and shield fill this place almost completely. On the wall you read: FEE FIE FOE FOO. There is a rusty door here."),
    84: (4, 5, "Junto al volcán", "By the volcano", "This room has hot walls that bulge inwards under the burning pressure they bear. We are so close to the heart of the furious volcano that its beat makes the whole structure shake. A fine dust mixed with ash falls from the ceiling, and small scorched rocks roll down the sides."),
    88: (4, 6, "Ante la jaula", "Before the cage", "It is a damp sloping passage, rather awkward and slippery, that ends in front of a very strong cage, fit to hold a terrible animal. In fact, it reeks of wild beast until you feel dizzy."),
    89: (3, 6, "La jaula del oso", "The bear's cage", "You are inside a stinking, dirty cage in the depths of the cavern. Today it is all that is left of the once well stocked underground zoo. An enormous bear tugs furiously at its chain to give you a welcome hug!"),
    90: (3, 7, "La Gran Cascada", "The Great Waterfall", "You are in a magnificent inner lake, in front of the foaming Great Waterfall. In the centre there is a whirlpool that sucks greedily. The light of your lamp makes beautiful plays of light in the spray, at times forming a multicoloured rainbow."),
    91: (8, 1, "El recolector", "The collector", "*** TREASURE COLLECTOR ***"),
}
# lo que el programa escribe detras del texto de la tabla, o en su lugar (tests/test_juego.py lo coteja con el juego)
MAZE = ("Esta parte del bosque es muy densa, los árboles te impiden orientarte bien y son todos muy parecidos. Vagas por entre la maleza buscando tu rumbo pero pronto te das cuenta de que estás algo despistadillo.")
MAS_TEXTO = {
    "a": {12: "junto a un enano que rabia de amargura.", 13: MAZE, 14: MAZE, 15: MAZE, 17: "El sol hace brillar algo en una rama.",
          26: "Estás en una depresión de 7 mts. El valle se estrecha hacia el Sur. Hay una fuerte reja metálica cerrada con un candado. Detrás de ella se ve una misteriosa entrada a las profundidades."},
    "b": {3: "Te encuentras en una pequeña cueva, rodeado de húmedas rocas. Los rayos del sol penetran a través de los barrotes de la cerrada reja. Hacia el Oeste sale un pasadizo bajo y oscuro que se pierde en el misterio.",
          7: "Un pajarillo revolotea por la estancia.", 10: "El precipicio queda al Oeste.", 11: "El precipicio queda al Oeste.",
          14: "Estás en un laberinto de pequeñas habitaciones entrelazadas.", 15: "Estás en un pequeño laberinto de habitaciones entrelazadas.",
          16: "Estás en un entrelazado laberinto de habitaciones pequeñas. Hay un agujero en el suelo.", 17: "Estás en un pequeño laberinto de entrelazadas habitaciones.",
          18: "Estás en un laberinto de habitaciones pequeñas entrelazadas.", 19: "Estás en un entrelazado laberinto de pequeñas habitaciones. Estás en la guarida del pirata cleptómano.",
          20: "Estás en un laberinto de ovales pasillos intercomunicados.", 21: "Estás en un intercomunicado laberinto de pasillos ovales.",
          22: "Estás en un laberinto de intercomunicados pasillos ovales.", 23: "Estás en un intercomunicado laberinto de ovales pasillos.",
          24: "Estás en un laberinto de pasillos ovales intercomunicados.", 38: "Una enorme serpiente te observa.",
          54: "Estás en una fétida madriguera llena de caca de dragón por todos lados. El olor es insoportable, pero del Norte llega una suave brisa húmeda. Frente a tí tienes al bissho más grande que hayas visto jamás.",
          64: "En el suelo hay unas semillas de Judías.", 74: "¡Te bloquea un fornido Troll que ruge: \"un tesoro has de dar para poder pasar\"!",
          75: "¡Te bloquea un fornido Troll que ruge: \"un tesoro has de dar para poder pasar\"!", 78: "Aquí hay una puerta herrumbrosa.",
          89: "¡Un enorme oso tira con furia de su cadena para darte un abrazo de bienvenida!", 91: "***RECOLECTOR DE TESOROS***"}}
SERPIENTE = ("cuando el pájaro espanta a la serpiente", "once the bird has scared the snake away")
SI = {"a": {}, "b": {(38, 53): SERPIENTE, (38, 39): SERPIENTE}}
# las que no estan en la tabla de conexiones: las hacen las ordenes GOTO de los procesos
MAS = {"a": [(10, "bajar", "down", 11, "con la linterna encendida se ve algo", "you need the lamp lit to see"), (11, "subir", "up", 10, "", "")],
       "b": [(3, "oeste", "west", 4, "", ""), (9, "oeste", "west", 10, "", ""), (10, "agitar varita", "wave the wand", 11, "aparece el puente", "the bridge appears"),
             (5, "XYZZY", "XYZZY", 91, "", ""), (91, "XYZZY", "XYZZY", 5, "", ""), (40, "RECOLECTOR", "RECOLECTOR", 91, "", ""), (91, "RECOLECTOR", "RECOLECTOR", 40, "", ""),
             (40, "MAGIA", "MAGIA", 73, "", ""), (73, "MAGIA", "MAGIA", 40, "sin la esmeralda: se queda aquí", "without the emerald: it stays here"),
             (38, "norte", "north", 39, *SERPIENTE), (54, "norte", "north", 55, "cuando atacas al dragón", "once you have attacked the dragon"),
             (72, "este", "east", 73, "sin llevar nada, o solo la esmeralda", "carrying nothing, or only the emerald"),
             (73, "oeste", "west", 72, "sin llevar nada, o solo la esmeralda", "carrying nothing, or only the emerald"),
             (64, "subir por el tronco", "up the trunk", 78, "con la planta regada dos veces", "once the plant has been watered twice"),
             (78, "entrar", "in", 90, "con la puerta aceitada y abierta", "with the door oiled and open"),
             (74, "cruzar el puente", "cross the bridge", 75, "pagando un tesoro al troll", "by paying the troll a treasure"),
             (75, "cruzar el puente", "cross the bridge", 74, "soltando antes al oso", "after letting the bear go"),
             (88, "entrar", "in", 89, "abriendo la jaula con la llave", "by opening the cage with the key")]}
OBJ_EN = {"a": ["a lit lamp", "a coin", "a lamp", "a tortilla", "a bottle", "a bottle of water", "a key", "a battery", "a pair of boots"],
          "b": ["a lit lamp", "a coin", "an unlit lamp", "a tortilla", "a bottle", "a bottle of water", "a key", "a battery", "a cage", "a magic wand", "a cage with a bird", "a bottle of oil",
                "a slightly charred human bone", "a pillow", "an axe", "a pebble", "a gold nugget", "a diamond", "a titanium bar", "a jewel", "some Indian spices", "a Persian carpet", "a sea trident",
                "a big pearl", "a golden egg", "a silver chain", "a platinum pyramid", "an emerald", "a Chinese vase", "a golden hook"]}
# lo que no esta desde el principio: sitio, objeto y como sale
ESCONDIDO = {"a": {11: [(1, "examinando el charco", "by examining the puddle")], 12: [(2, "la da el enano a cambio de las botas", "the dwarf gives it in exchange for the boots")],
                   16: [(6, "cae al agitar la rama", "it falls when you shake the branch")], 18: [(3, "la deja Elfito", "Elfito leaves it")]},
             "b": {9: [(16, "soplando la niebla", "by blowing the mist away")], 38: [(19, "al irse la serpiente", "when the snake leaves")], 51: [(23, "rueda desde la almeja, con el tridente", "it rolls down from the clam, with the trident")],
                   54: [(21, "al irse el dragón", "when the dragon leaves")], 75: [(25, "al soltar al oso", "when you let the bear go")]}}
CAIDA = ("Si saltas, o sigues hacia el vacío, te matas.", "Jump, or walk on into the void, and you die.")
NOTA = {"a": {3: ("Aquí empieza la primera parte.", "The first part starts here."), 9: CAIDA, 12: ("El enano se tira al volcán si te vas y vuelves sin darle las botas.", "The dwarf jumps into the volcano if you leave and come back without giving him the boots."), 17: CAIDA,
              18: ("Todo lo que dejes en el suelo aquí desaparece.", "Anything you drop here disappears."), 20: ("Aquí llora Elfito, la segunda vez que pasas.", "Elfito is crying here, the second time you come by."), 23: CAIDA,
              26: ("Se entra con cinco objetos justos: linterna con pila, botella, llave, moneda y tortilla. La clave que te da depende de cómo lleves la linterna y la botella.",
                   "You go in with exactly five objects: lamp with battery, bottle, key, coin and tortilla. The password you get depends on the state of the lamp and the bottle."), 28: CAIDA},
        "b": {3: ("Aquí empieza y acaba la segunda parte.", "The second part starts and ends here."), 10: ("Un paso hacia la fisura y te matas.", "One step towards the fissure and you die."),
              14: ("Muchas salidas del laberinto vuelven al mismo sitio.", "Many exits of the maze lead back to the same place."), 25: ("La moneda paga una recarga que ya no se gasta.", "The coin pays for a recharge that never runs out."),
              91: ("Aquí se dejan los catorce tesoros.", "This is where the fourteen treasures go."), 68: ("La almohada sirve para que el jarrón no se rompa.", "The pillow keeps the vase from breaking.")}}


def baja(t):
    t = re.sub(r"\{14\}.*?\{15\}", "", t)                        # detras del nombre va su dibujito, hecho con letras
    return t[0].lower() + t[1:].rstrip(".")


def texto(cara, tab, n):
    return " ".join((re.sub(r"\{1[45]\}", "", tab[n]) + " " + MAS_TEXTO[cara].get(n, "")).split())


def sitios(cara):
    d = A.Daad(A.memoria([(modulos.crudo("aventura_" + cara), 0x100)]), {"corrige": modulos.PERDIDOS[cara]})
    tab, con, ob, r = d.tabla("t_localidades", d.n_loc), d.conexiones(), d.objetos(), []
    for n, (x, y, es, en, tr) in (A_ if cara == "a" else B_).items():
        s = {"n": n, "nombre_es": es, "nombre_en": en, "texto_es": texto(cara, tab, n), "texto_en": tr, "x": x, "y": y, "salidas": []}
        for v, a, _c in con[n]:
            if a in (0, n):                                      # a ninguna parte (la muerte) o al mismo sitio
                continue
            si = SI[cara].get((n, a), ("", ""))
            s["salidas"].append({"por_es": POR[v][0], "por_en": POR[v][1], "a": a, "si_es": si[0], "si_en": si[1]})
        for de, pes, pen, a, ses, sen in MAS[cara]:
            if de == n:
                s["salidas"].append({"por_es": pes, "por_en": pen, "a": a, "si_es": ses, "si_en": sen})
        o = [(baja(q["nombre"]), OBJ_EN[cara][q["n"]]) for q in ob if q["donde"] == n]
        for k, e1, e2 in ESCONDIDO[cara].get(n, []):
            o.append(("%s (%s)" % (baja(ob[k]["nombre"]), e1), "%s (%s)" % (OBJ_EN[cara][k], e2)))
        s["objetos_es"], s["objetos_en"] = [q[0] for q in o], [q[1] for q in o]
        s["nota_es"], s["nota_en"] = NOTA[cara].get(n, ("", ""))
        r.append(s)
    return sorted(r, key=lambda s: s["n"])


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    print(json.dumps(sitios(sys.argv[1]), indent=1, ensure_ascii=False))
