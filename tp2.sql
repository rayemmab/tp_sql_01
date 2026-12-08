-- 1 - requete

SELECT
    ville_nom_reel,
    ville_population_2012
FROM villes_france_free
ORDER BY ville_population_2012 DESC
LIMIT 10;

/* 
Paris	2211000
Marseille	851400
Lyon	474900
Toulouse	439600
Nice	344900
Nantes	283300
Strasbourg	272100
Montpellier	253000
Bordeaux	235900
Lille	225800
*/

-- 2 - requete

SELECT ville_nom_reel, ville_surface
FROM villes_france_free
WHERE ville_surface IS NOT NULL
ORDER BY ville_surface ASC
LIMIT 50;

/*

Castelmoron-d'Albret	0.04
Plessix-Balisson	0.08
Vaudherland	0.09
Lannoy	0.18
Saint-Antoine	0.2
Mallièvre	0.2
La Ferrière-sur-Risle	0.24
Sainte-Marie	0.28
Bourg-le-Roi	0.36
Mont-Louis	0.39
Le Catelet	0.41
Riverie	0.42
La Roche-Bernard	0.43
Châtelaudren	0.46
Moncontour	0.48
Sainte-Foy-la-Grande	0.51
Sassis	0.53
Saint-Laurent-sur-Saône	0.53
Thuy	0.53
Monpazier	0.53
Vieux-Port	0.57
Bécherel	0.57
Saint-Jean-de-Losne	0.58
Mont-Dauphin	0.58
Fays-la-Chapelle	0.58
Barfleur	0.6
Île-de-Sein	0.6
Neufvillage	0.61
Saint-Thiébault	0.61
Le Mêle-sur-Sarthe	0.62
Schirrhoffen	0.63
La Loge	0.68
La Walck	0.68
Le Pré-Saint-Gervais	0.7
Armenteule	0.71
Sainte-Ruffine	0.71
Couptrain	0.71
Margency	0.72
Noës-près-Troyes	0.73
Île-Molène	0.75
Lugagnan	0.75
Chêne-Sec	0.76
Gouzangrez	0.77
Piazzali	0.78
Saint-Pantaléon	0.78
Château-Verdun	0.79
Estarvielle	0.82
Trébons-de-Luchon	0.83
Bourg-sous-Châtelet	0.84
Locquénolé	0.85

*/

-- 3 - requete

SELECT departement_code, departement_nom
FROM departement
WHERE departement_code LIKE '97%';

/*
971	Guadeloupe
972	Martinique
973	Guyane
974	Réunion
976	Mayotte
*/

-- 4 - requete

SELECT
    v.ville_nom_reel,
    v.ville_population_2012,
    d.departement_nom
FROM villes_france_free AS v
INNER JOIN departement AS d
    ON v.ville_departement = d.departement_code
ORDER BY v.ville_population_2012 DESC
LIMIT 10;

/*
Paris	2211000	Paris
Marseille	851400	Bouches-du-Rhône
Lyon	474900	Rhône
Toulouse	439600	Haute-Garonne
Nice	344900	Alpes-Maritimes
Nantes	283300	Loire-Atlantique
Strasbourg	272100	Bas-Rhin
Montpellier	253000	Hérault
Bordeaux	235900	Gironde
Lille	225800	Nord
*/

-- 5 - requete

SELECT
    d.departement_nom,
    d.departement_code,
    COUNT(v.ville_id) AS nombre_communes
FROM departement AS d
LEFT JOIN villes_france_free AS v
    ON d.departement_code = v.ville_departement
GROUP BY
    d.departement_id,
    d.departement_nom,
    d.departement_code
ORDER BY nombre_communes DESC;

/*
Pas-de-Calais	62	895
Aisne	02	816
Somme	80	782
Seine-Maritime	76	745
Moselle	57	730
Calvados	14	706
Côte-d'or	21	706
Oise	60	693
Eure	27	675
Nord	59	650
Marne	51	620
Manche	50	601
Doubs	25	594
Meurthe-et-Moselle	54	594
Haute-Garonne	31	589
Saône-et-Loire	71	573
Dordogne	24	557
Pyrénées-Atlantiques	64	547
Haute-Saône	70	545
Jura	39	544
Gironde	33	542
Isère	38	533
Bas-Rhin	67	527
Vosges	88	515
Seine-et-Marne	77	514
Orne	61	505
Meuse	55	500
Hautes-Pyrénées	65	474
Charente-Maritime	17	472
Puy-de-Dôme	63	470
Ardennes	08	463
Gers	32	463
Yonne	89	455
Aude	11	438
Aube	10	433
Haute-Marne	52	433
Ain	01	419
Charente	16	404
Eure-et-Loir	28	403
Haut-Rhin	68	377
Sarthe	72	375
Côtes-d'armor	22	373
Drôme	26	369
Maine-et-Loire	49	363
Gard	30	353
Ile-et-Vilaine	35	353
Hérault	34	343
Lot	46	340
Ardèche	07	339
Loiret	45	334
Ariège	09	332
Landes	40	331
Loire	42	327
Tarn	81	323
Allier	03	320
Lot-et-Garonne	47	319
Nièvre	58	312
Savoie	73	305
Deux-Sèvres	79	305
Aveyron	12	304
Haute-Savoie	74	294
Rhône	69	293
Loir-et-Cher	41	291
Cher	18	290
Corrèze	19	286
Finistère	29	283
Vendée	85	282
Vienne	86	281
Indre-et-Loire	37	277
Yvelines	78	262
Mayenne	53	261
Morbihan	56	261
Cantal	15	260
Creuse	23	260
Haute-Loire	43	260
Indre	36	247
Haute-corse	2b	236
Pyrénées-Orientales	66	226
Loire-Atlantique	44	221
Haute-Vienne	87	201
Alpes-de-Haute-Provence	04	200
Essonne	91	196
Tarn-et-Garonne	82	195
Lozère	48	185
Val-d'oise	95	185
Hautes-Alpes	05	177
Alpes-Maritimes	06	163
Var	83	153
Vaucluse	84	151
Corse-du-sud	2a	124
Bouches-du-Rhône	13	119
Territoire de Belfort	90	102
Val-de-Marne	94	47
Seine-Saint-Denis	93	40
Hauts-de-Seine	92	36
Guadeloupe	971	34
Martinique	972	34
Réunion	974	24
Guyane	973	22
Mayotte	976	17
Paris	75	1
*/

-- 6 - requete

SELECT
    d.departement_nom,
    d.departement_code,
    SUM(v.ville_surface) AS superficie_totale
FROM departement AS d
INNER JOIN villes_france_free AS v
    ON d.departement_code = v.ville_departement
GROUP BY
    d.departement_id,
    d.departement_nom,
    d.departement_code
ORDER BY superficie_totale DESC
LIMIT 10;

/*
Guyane	973	83531
Gironde	33	9975.590021006763
Landes	40	9242.600034713745
Dordogne	24	9060.009986400604
Côte-d'or	21	8763.209993898869
Aveyron	12	8735.12000989914
Saône-et-Loire	71	8574.689991354942
Marne	51	8161.580004692078
Puy-de-Dôme	63	7969.659985780716
Pyrénées-Atlantiques	64	7644.760017037392
*/

-- 7 - requete

/*
4260
*/

-- 8 - requete

SELECT
    ville_nom_reel,
    COUNT(*) AS nombre_occurrences
FROM villes_france_free
GROUP BY ville_nom_reel
HAVING COUNT(*) > 1
ORDER BY nombre_occurrences DESC;

/*
Sainte-Colombe	14
Saint-Sauveur	12
Beaulieu	11
Sainte-Marie	11
Le Pin	10
Saint-Aubin	10
Saint-Loup	10
Saint-Rémy	10
Saint-Sulpice	10
Beaumont	9
Saint-Christophe	9
Saint-Hilaire	9
Saint-Marcel	9
Saint-Médard	9
Saint-Michel	9
Saint-Paul	9
Brion	8
Forges	8
Saint-Clément	8
Saint-Georges	8
Saint-Hippolyte	8
Saint-Just	8
Saint-Léger	8
Saint-Pierre	8
Sainte-Croix	8
Sainte-Radegonde	8
Verrières	8
Belmont	7
Bussières	7
Caumont	7
Faverolles	7
Ferrières	7
Fleury	7
Francheville	7
Mons	7
Montaut	7
Ormes	7
Saint-Avit	7
Saint-Barthélemy	7
Saint-Julien	7
Saint-Laurent	7
Saint-Martin	7
Saint-Saturnin	7
Saint-Symphorien	7
Sainte-Gemme	7
Varennes	7
Villeneuve	7
Angles	6
Apremont	6
Bagneux	6
Beaufort	6
Bordes	6
Brie	6
Courcelles	6
Fontenay	6
La Rochette	6
Marigny	6
Mazerolles	6
Montgaillard	6
Montigny	6
Saint-Aignan	6
Saint-André	6
Saint-Brice	6
Saint-Félix	6
Saint-Gilles	6
Saint-Martial	6
Saint-Martin-des-Champs	6
Salles	6
Aubigny	5
Bellefontaine	5
Celles	5
Charmes	5
Châteauneuf	5
Châtillon	5
Chaumont	5
Colombier	5
Colombiers	5
Conteville	5
Dommartin	5
Fontanès	5
Fresnes	5
Garde	5
Grandchamp	5
Hauteville	5
Jonquières	5
La Boissière	5
Lignerolles	5
Longueville	5
Maizières	5
Orville	5
Périgny	5
Pommiers	5
Prades	5
Préaux	5
Saint-Agnan	5
Saint-Benoît	5
Saint-Cyprien	5
Saint-Cyr	5
Saint-Denis	5
Saint-Didier	5
Saint-Germain	5
Saint-Gervais	5
Saint-Léonard	5
Saint-Mard	5
Saint-Maur	5
Saint-Maurice	5
Saint-Vincent	5
Sainte-Anne	5
Sainte-Eulalie	5
Sainte-Geneviève	5
Sainte-Hélène	5
Sauveterre	5
Savigny	5
Thil	5
Aigremont	4
Aigues-Vives	4
Andilly	4
Arques	4
Artigues	4
Bannes	4
Baron	4
Beaupuy	4
Beaurepaire	4
Beauvoir	4
Bellegarde	4
Berneuil	4
Besse	4
Boncourt	4
Campagne	4
Cernay	4
Chalais	4
Chambon	4
Champagne	4
Champeaux	4
Chanteloup	4
Chapelle	4
Chappes	4
Châtenay	4
Châtenois	4
Chazelles	4
Chevannes	4
Clermont	4
Coutures	4
Croisilles	4
Dampierre	4
Favières	4
Goupillières	4
Gourdon	4
Grèzes	4
La Celle	4
La Chapelle	4
La Ferrière	4
La Trinité	4
Lasserre	4
Le Breuil	4
Le Vernet	4
Lignières	4
Louvigny	4
Magny	4
Marolles	4
Mars	4
Marsac	4
Molières	4
Monségur	4
Mont-Saint-Martin	4
Montauriol	4
Montfaucon	4
Montfort	4
Montpeyroux	4
Montréal	4
Montreuil	4
Moutiers	4
Naves	4
Noyers	4
Ormoy	4
Pierrefitte	4
Plaisance	4
Poligny	4
Rieux	4
Romain	4
Rosières	4
Rouffiac	4
Sailly	4
Saint-Antoine	4
Saint-Arnoult	4
Saint-Bernard	4
Saint-Caprais	4
Saint-Clair	4
Saint-Firmin	4
Saint-Germain-des-Prés	4
Saint-Germier	4
Saint-Joseph	4
Saint-Léon	4
Saint-Louis	4
Saint-Mesmin	4
Saint-Ouen	4
Saint-Palais	4
Saint-Pierre-le-Vieux	4
Saint-Prix	4
Saint-Romain	4
Saint-Savin	4
Saint-Sigismond	4
Saint-Simon	4
Saint-Vallier	4
Saint-Victor	4
Sainte-Cécile	4
Sainte-Foy	4
Sainte-Suzanne	4
Selles	4
Urville	4
Vaux	4
Verneuil	4
Vicq	4
Villars	4
Villedieu	4
Villers-le-Sec	4
Villiers-le-Sec	4
Vincelles	4
Allonnes	3
Amance	3
Auge	3
Aulnay	3
Aulon	3
Auriac	3
Auterive	3
Avèze	3
Avrainville	3
Avricourt	3
Avrilly	3
Azé	3
Baigneaux	3
Bailleul	3
Bannay	3
Barges	3
Barjac	3
Barville	3
Baugy	3
Beauvilliers	3
Belleville	3
Belval	3
Bièvres	3
Billy	3
Biron	3
Boisset	3
Bonnay	3
Bonneval	3
Bonnevaux	3
Bonneville	3
Bouillac	3
Boussac	3
Bouville	3
Brassac	3
Braux	3
Bretigny	3
Brousse	3
Bully	3
Buxeuil	3
Cabannes	3
Cahuzac	3
Cambes	3
Castanet	3
Castillon	3
Cérilly	3
Champagney	3
Champs	3
Changé	3
Changy	3
Charmoy	3
Charny	3
Chassy	3
Châteauvieux	3
Châtelus	3
Châtres	3
Chaux	3
Chenay	3
Chevrières	3
Chilly	3
Comps	3
Coudray	3
Coulonges	3
Courcy	3
Cours	3
Crespin	3
Cuverville	3
Dannemarie	3
Dompierre	3
Dury	3
Épagny	3
Épieds	3
Esparron	3
Essards	3
Essarts	3
Étréchy	3
Fabas	3
Fargues	3
Fay	3
Flagy	3
Flers	3
Floirac	3
Fons	3
Fontaine	3
Fontaines	3
Fontenelle	3
Fossé	3
Fourneaux	3
Franqueville	3
Gaujac	3
Gensac	3
Ger	3
Gignac	3
Givry	3
Glatigny	3
Gondreville	3
Gorges	3
Grange	3
Grazac	3
Grigny	3
Haucourt	3
Hauterive	3
Ingrandes	3
Janville	3
Juillac	3
Juillé	3
Jussy	3
Juvigny	3
L'Épine	3
La Chaux	3
La Garde	3
La Villedieu	3
Laas	3
Labatut	3
Langon	3
Lansac	3
Larroque	3
Lassy	3
Lavalette	3
Le Favril	3
Le Noyer	3
Le Theil	3
Loges	3
Longchamp	3
Loupiac	3
Lucey	3
Lussac	3
Lux	3
Maillé	3
Maisons	3
Marcy	3
Marignac	3
Marmagne	3
Marnay	3
Marseillan	3
Martigny	3
Massy	3
Maubec	3
Maurens	3
Mauvezin	3
Mées	3
Melay	3
Mérignac	3
Millery	3
Molay	3
Monestier	3
Mont	3
Mont-Saint-Jean	3
Montagny	3
Montaigu	3
Montastruc	3
Montclar	3
Montégut	3
Monteils	3
Montels	3
Montesquieu	3
Montignac	3
Montlaur	3
Montpezat	3
Moulins	3
Moussey	3
Moussy	3
Moyenneville	3
Neuilly	3
Neuvy	3
Noailhac	3
Noailles	3
Nozay	3
Ognes	3
Oisy	3
Passy	3
Paulhac	3
Perthes	3
Pierrepont	3
Pouillé	3
Pradines	3
Préchac	3
Presles	3
Pringy	3
Prunet	3
Prunières	3
Pujols	3
Renneville	3
Richebourg	3
Rives	3
Rivière	3
Rivières	3
Rocles	3
Rocquigny	3
Romagne	3
Roquefort	3
Rosay	3
Rosnay	3
Rouvray	3
Rouvres	3
Rully	3
Saint-Alban	3
Saint-Amand	3
Saint-Amans	3
Saint-Angel	3
Saint-Augustin	3
Saint-Brès	3
Saint-Christol	3
Saint-Éloi	3
Saint-Eugène	3
Saint-Georges-du-Bois	3
Saint-Jean-le-Vieux	3
Saint-Juéry	3
Saint-Martin-du-Mont	3
Saint-Maximin	3
Saint-Nazaire	3
Saint-Pardoux	3
Saint-Père	3
Saint-Pierre-d'Entremont	3
Saint-Pierre-du-Mont	3
Saint-Pierremont	3
Saint-Priest	3
Saint-Privat	3
Saint-Sernin	3
Saint-Siméon	3
Saint-Sornin	3
Saint-Sylvain	3
Saint-Sylvestre	3
Saint-Thibault	3
Saint-Vérand	3
Sainte-Agnès	3
Sainte-Catherine	3
Sancourt	3
Sarry	3
Sauzet	3
Segonzac	3
Serres	3
Souvigné	3
Subligny	3
Sully	3
Surville	3
Tailly	3
Tauriac	3
Termes	3
Ternant	3
Ternay	3
Thoiry	3
Tilly	3
Torcy	3
Ussel	3
Valence	3
Valleroy	3
Vareilles	3
Vars	3
Vergné	3
Vernon	3
Vers	3
Vignes	3
Villeroy	3
Viry	3
Vitrac	3
Viviers	3
Vrigny	3
Abancourt	2
Abbécourt	2
Aboncourt	2
Abzac	2
Achères	2
Acqueville	2
Aiglun	2
Aigne	2
Aigueperse	2
Ainvelle	2
Aix	2
Alaincourt	2
Albas	2
Albiac	2
Allainville	2
Allemant	2
Alleuds	2
Alleyrat	2
Allonne	2
Allons	2
Ally	2
Alos	2
Ambleville	2
Amfreville	2
Amfreville-les-Champs	2
Amilly	2
Anais	2
Ancerville	2
Anché	2
Angerville	2
Angliers	2
Annay	2
Antignac	2
Antigny	2
Antilly	2
Antras	2
Arçay	2
Arcey	2
Arches	2
Arçon	2
Ardon	2
Argelos	2
Arguel	2
Armancourt	2
Arpheuilles	2
Arry	2
Ars	2
Artix	2
Arville	2
Asnois	2
Aspach	2
Aspremont	2
Asques	2
Assigny	2
Athée	2
Athie	2
Athies	2
Attigny	2
Aube	2
Aubérive	2
Aubiac	2
Aubigné	2
Aubin	2
Aubusson	2
Aucamville	2
Augy	2
Aujac	2
Aumont	2
Aureilhan	2
Aurel	2
Aurensan	2
Auteuil	2
Autheuil	2
Authie	2
Authon	2
Autreville	2
Autrey	2
Auvers	2
Auxon	2
Auxy	2
Avançon	2
Avillers	2
Avoine	2
Avon	2
Avrillé	2
Azerat	2
Bages	2
Bagnols	2
Bailly	2
Bais	2
Balan	2
Ballon	2
Barbery	2
Barby	2
Barly	2
Bars	2
Barsac	2
Bassens	2
Batilly	2
Baubigny	2
Baudrecourt	2
Baudreville	2
Baye	2
Bazancourt	2
Beaucaire	2
Beauchamps	2
Beauchêne	2
Beaujeu	2
Beaumé	2
Beaumesnil	2
Beauregard	2
Beaurieux	2
Beauville	2
Beauvoisin	2
Becquigny	2
Bédeille	2
Belcastel	2
Bélesta	2
Belleau	2
Bellefond	2
Bellengreville	2
Belvézet	2
Bénac	2
Bénouville	2
Benque	2
Béon	2
Berlancourt	2
Bernac	2
Berville	2
Bethon	2
Béthonvilliers	2
Beuvillers	2
Bey	2
Beynes	2
Bias	2
Bierné	2
Birac	2
Bitry	2
Bize	2
Blacy	2
Blamont	2
Blandy	2
Blanot	2
Blanquefort	2
Blanzac	2
Blécourt	2
Blémerey	2
Bligny	2
Bois-d'Arcy	2
Bois-le-Roi	2
Boisemont	2
Boismont	2
Boissey	2
Boissières	2
Boitron	2
Bolleville	2
Bompas	2
Bonnac	2
Bonnes	2
Bonneuil	2
Bonnières	2
Bonson	2
Boos	2
Borne	2
Boucé	2
Bouilly	2
Bouin	2
Bouloc	2
Bourg	2
Bourgneuf	2
Bournazel	2
Bours	2
Boussay	2
Bousse	2
Bouvron	2
Bouxwiller	2
Boyer	2
Brainville	2
Branne	2
Brassy	2
Brax	2
Bray	2
Brécé	2
Brécy	2
Brens	2
Bressolles	2
Bretagne	2
Breteuil	2
Breuil	2
Breuillet	2
Brévillers	2
Briaucourt	2
Brignac	2
Brinay	2
Brognon	2
Broyes	2
Buc	2
Buchy	2
Buhl	2
Burcy	2
Bure	2
Bures	2
Bussy	2
Bussy-la-Pesle	2
Bussy-le-Repos	2
Buthiers	2
Buxerolles	2
Buzancy	2
Cabanès	2
Cabrières	2
Cagny	2
Calès	2
Callian	2
Calmont	2
Camon	2
Campagnac	2
Campeaux	2
Campigny	2
Canapville	2
Canchy	2
Canet	2
Canteloup	2
Caro	2
Cars	2
Cassagne	2
Cassagnes	2
Cassagnoles	2
Castagnède	2
Castex	2
Castres	2
Caubous	2
Caurel	2
Cazalis	2
Cazals	2
Cazilhac	2
Celle	2
Cellettes	2
Cerdon	2
Cernon	2
Cerqueux	2
Cervières	2
Cescau	2
Cézac	2
Chagny	2
Chalus	2
Chambord	2
Chambry	2
Chambœuf	2
Champagnac	2
Champagnat	2
Champfleury	2
Champignolles	2
Champigny	2
Champlin	2
Champniers	2
Champvans	2
Charbonnières	2
Charleval	2
Charly	2
Charmoille	2
Charmois	2
Charmont	2
Charnay	2
Charron	2
Charroux	2
Chassagne	2
Chasselay	2
Chassignolles	2
Châteaubourg	2
Châteaudouble	2
Châteaufort	2
Châtelneuf	2
Châtenoy	2
Châtonnay	2
Chaudefontaine	2
Chaudenay	2
Chaumot	2
Chaussy	2
Chavagnac	2
Chavannes	2
Chavigny	2
Chazeuil	2
Chelles	2
Chemilly	2
Chenereilles	2
Chéniers	2
Chepy	2
Chérancé	2
Cherisy	2
Cherré	2
Chessy	2
Chevillon	2
Chèvreville	2
Chevry	2
Chezelles	2
Chiddes	2
Chirac	2
Choux	2
Cintray	2
Civray	2
Cize	2
Claix	2
Clamecy	2
Clans	2
Clarac	2
Claret	2
Clefs	2
Cléry	2
Clessé	2
Cléville	2
Clion	2
Cluses	2
Cogny	2
Coincy	2
Collongues	2
Combes	2
Condamine	2
Condat	2
Condes	2
Contes	2
Contré	2
Contres	2
Corbières	2
Corbon	2
Cormeilles	2
Cornille	2
Coublanc	2
Coulanges	2
Coulombiers	2
Coulombs	2
Coulonces	2
Courbouzon	2
Courchamps	2
Courdemanche	2
Courmont	2
Courtefontaine	2
Courtenay	2
Courtomer	2
Couvains	2
Coux	2
Crans	2
Craon	2
Cras	2
Crasville	2
Cravant	2
Crépy	2
Creysse	2
Crissey	2
Croix	2
Cros	2
Cuisy	2
Cuq	2
Curel	2
Cussac	2
Cutry	2
Cuves	2
Cuy	2
Cuzieu	2
Dame-Marie	2
Damery	2
Dancé	2
Désertines	2
Dienne	2
Diou	2
Domfront	2
Donjeux	2
Donzac	2
Douchy	2
Doudeauville	2
Doux	2
Drocourt	2
Droisy	2
Durfort	2
Échevannes	2
Écuelles	2
Émanville	2
Ennery	2
Entraigues	2
Escamps	2
Espinasse	2
Esse	2
Estables	2
Estaing	2
Estivareilles	2
Estrées	2
Étaules	2
Éterpigny	2
Étrépilly	2
Évry	2
Falaise	2
Famechon	2
Faramans	2
Farges	2
Faugères	2
Faux	2
Fayet	2
Fays	2
Feings	2
Félines	2
Fenioux	2
Fenouillet	2
Festigny	2
Filain	2
Fins	2
Flacey	2
Flagey	2
Flamanville	2
Flavigny	2
Flée	2
Fleurac	2
Fleuré	2
Foissac	2
Folleville	2
Fontaine-Notre-Dame	2
Fontcouverte	2
Fontenailles	2
Fontenoy	2
Fos	2
Fosses	2
Fouchécourt	2
Foucherans	2
Fouchères	2
Fougeré	2
Fougerolles	2
Fouilloy	2
Fourques	2
Fours	2
Francières	2
François	2
Franconville	2
Freneuse	2
Frénois	2
Fréville	2
Frôlois	2
Fromentières	2
Fronsac	2
Frontenac	2
Gabriac	2
Gajan	2
Gargas	2
Garrigues	2
Gauville	2
Geay	2
Genay	2
Générac	2
Gennes	2
Génos	2
Genouillac	2
Genouillé	2
Genouilly	2
Germaine	2
Germigney	2
Germigny	2
Gigny	2
Gilley	2
Giraumont	2
Girolles	2
Gland	2
Gommecourt	2
Gommerville	2
Goulles	2
Gours	2
Goussainville	2
Gouttières	2
Gouy	2
Grand-Camp	2
Grandcourt	2
Grandfontaine	2
Grandvilliers	2
Granges	2
Gras	2
Grenay	2
Grignols	2
Grignon	2
Griselles	2
Grisolles	2
Gron	2
Guerville	2
Guillac	2
Guilly	2
Halloy	2
Haraucourt	2
Hargicourt	2
Hargnies	2
Hautecour	2
Haux	2
Hayes	2
Hébécourt	2
Hécourt	2
Héricourt	2
Herly	2
Herqueville	2
Héry	2
Heudicourt	2
Heuqueville	2
Homps	2
Houssay	2
Ifs	2
Igé	2
Igney	2
Igny	2
Issé	2
Janvry	2
Jouy	2
Juilly	2
L'Étoile	2
L'Isle-Jourdain	2
La Barre	2
La Bastide	2
La Bazoge	2
La Bazoque	2
La Bellière	2
La Bosse	2
La Bretenière	2
La Bussière	2
La Cellette	2
La Chapelle-Bâton	2
La Chapelle-Blanche	2
La Chapelle-Gauthier	2
La Chapelle-Neuve	2
La Chapelle-Saint-Sauveur	2
La Chaussée	2
La Colombe	2
La Couture	2
La Feuillie	2
*/

-- 9 - requete

SELECT
    ville_nom_reel,
    ville_surface
FROM villes_france_free
WHERE ville_surface > (
    SELECT AVG(ville_surface)
    FROM villes_france_free
    WHERE ville_surface IS NOT NULL
);

/*
Péron	26.01
Neuville-les-Dames	26.59
Hotonnes	28.4
Songieu	20.58
Chazey-sur-Ain	21.95
Culoz	19.36
Marboz	40.14
Foissiat	40.36
Treffort-Cuisiat	39.41
Saint-Étienne-du-Bois	28.38
Hauteville-Lompnes	50.34
Saint-Trivier-sur-Moignans	41.99
Poncin	19.77
Villereversure	17.45
Saint-Martin-du-Mont	28.09
Confrançon	18.17
Saint-Didier-sur-Chalaronne	24.98
Condeissiat	21.64
Chalamont	32.88
Le Plantay	19.96
Versailleux	18.77
Saint-André-de-Corcy	20.73
Péronnas	17.55
Saint-Jean-sur-Reyssouze	27.48
Neuville-sur-Ain	19.79
Balan	18.04
Nurieux-Volognat	19.34
Saint-Maurice-de-Gourdans	25.39
Chézery-Forens	46.57
Le Petit-Abergement	26.95
Cormoz	19.56
Matafelon-Granges	21.54
Châtillon-en-Michaille	37.62
Polliat	20.07
Izernore	20.86
Saint-Nizier-le-Désert	24.96
Illiat	20.37
Saint-Benoît	21.65
Dortan	18.11
Miribel	24.49
Villeneuve	26.79
Villars-les-Dombes	24.65
Thézillieu	26.25
Civrieux	19.76
Thoiry	28.93
Cormaranche-en-Bugey	18.92
Divonne-les-Bains	33.88
Saint-André-sur-Vieux-Jonc	24.22
Meillonnas	17.74
Ceyzérieu	19.72
Jasseron	18.93
Corveissiat	22.69
Charix	18.27
Bâgé-la-Ville	39.68
Lagnieu	27.25
Attignat	18.69
Ambérieu-en-Bugey	24.6
Crozet	27.47
Champagne-en-Valromey	18.16
Saint-Nizier-le-Bouchoux	28.3
Anglefort	29.26
Bény	18.25
Injoux-Génissiat	29.61
Chanay	18.1
Châtillon-sur-Chalaronne	17.98
Viriat	45.03
Belleydoux	17.63
Chavannes-sur-Suran	21.5
Saint-Martin-du-Frêne	19.14
Oyonnax	36.18
Mionnay	19.62
Lescheroux	20.05
Montluel	40.11
Le Poizat	17.9
Mézériat	19.17
Belley	22.42
Corbonod	31.59
Saint-Paul-de-Varax	25.97
Hautecourt-Romanèche	21.6
Druillat	20.72
Dompierre-sur-Veyle	29.1
Pérouges	18.97
Lélex	17.63
Saint-Vulbas	21.44
Échallon	28.09
Vonnas	17.81
Bouligneux	26.09
Champdor	17.37
Champfromier	32.4
Le Grand-Abergement	31.92
Lhuis	24.43
Romans	22.32
Saint-Rambert-en-Bugey	28.55
Ambronay	33.55
Villette-sur-Ain	19.38
Brénod	23.79
Lent	31.48
Marsonnas	18.38
Bourg-en-Bresse	23.86
Saint-Étienne-sur-Chalaronne	20.99
Bohas-Meyriat-Rignat	23.51
Vieu-d'Izenave	23.73
Arbigny	17.47
Sandrans	29.02
Mijoux	22
Belmont-Luthézieu	19.77
Arbent	23.49
Sutrieu	19.05
Aranc	21.65
Curciat-Dongalon	23.94
Loyettes	21.28
Gex	32.02
Lapeyrouse	20.04
Saint-Gobain	29.73
Prouvais	18.22
Montaigu	23.51
Guignicourt	17.74
La Bouteille	19
Chaourse	18.6
Baulne-en-Brie	18.89
Aubenton	23.7
Origny-Sainte-Benoite	23.3
Chézy-sur-Marne	22.43
Laon	42
Saint-Michel	42.2
Arcy-Sainte-Restitue	26.43
Grandlup-et-Fay	20.3
Trélou-sur-Marne	20.35
Nogent-l'Artaud	23.99
Saint-Erme-Outre-et-Ramecourt	20.11
Tavaux-et-Pontséricourt	25.42
Neuilly-Saint-Front	17.89
Tergnier	17.95
La Ferté-Milon	18.35
Épieds	18.66
La Ferté-Chevresis	23.92
Samoussy	25.04
Macquigny	20.18
La Flamengrie	26.43
La Malmaison	25.61
Épaux-Bézu	19.5
Coulonges-Cohan	28.75
Amifontaine	27.9
Étréaupont	17.59
Hirson	33.77
Sissonne	53.53
Ribemont	26.91
Monceau-le-Neuf-et-Faucouzy	19.72
Dizy-le-Gros	19.96
Beaurevoir	21.73
Nizy-le-Comte	31.53
Ambleny	17.32
Puisieux-et-Clanlieu	17.42
Chouy	20.03
Landifay-et-Bertaignemont	19.6
Lappion	23.71
Charly-sur-Marne	20.52
Coyolles	24.55
Watigny	21.12
Buironfosse	17.6
Viels-Maisons	21.44
Any-Martin-Rieux	17.73
Montlevon	22.65
Crécy-sur-Serre	17.9
Le Nouvion-en-Thiérache	48.42
Viry-Noureuil	17.76
Crépy	27.7
Saint-Quentin	22.56
Fère-en-Tardenois	20.4
Gouy	17.6
Fontaine-lès-Vervins	19.74
Villers-Cotterêts	41.71
Bohain-en-Vermandois	31.74
Mondrepuis	20.33
Juvincourt-et-Damary	29.82
Essômes-sur-Marne	28.55
Andelaroche	20.28
Montaiguët-en-Forez	22.49
Garnat-sur-Engièvre	18.74
Arronnes	26
La Chapelle-aux-Chasses	25.96
Saint-Palais	20.3
Fleuriel	28.05
Bayet	22.58
Huriel	34.92
Deux-Chaises	41.01
Saint-Priest-en-Murat	25.48
Neuilly-en-Donjon	25.02
Isle-et-Bardais	44.65
Domérat	35.54
Saint-Menoux	27.62
Archignat	24.35
Saligny-sur-Roudon	57.77
Souvigny	44.35
Louroux-Hodement	29.18
Hyds	18.71
Buxières-les-Mines	46.95
Beaulon	63.98
Doyet	27.58
Vallon-en-Sully	38.02
Meaulne	21.07
Bourbon-l'Archambault	54.84
Néris-les-Bains	33.13
Lavoine	17.53
Liernolles	37.31
Meillers	23.48
Arfeuilles	59.56
Boucé	21.68
Teillet-Argenty	21.99
Yzeure	43.24
Gannat	36.85
Loddes	23.49
La Ferté-Hauterive	18.88
Espinasse-Vozelle	17.87
Neuvy	19.03
Chappes	18.6
Theneuille	39.73
Saint-Ennemond	38.08
Montluçon	20.67
Vitray	29.03
Cressanges	41.76
Autry-Issards	19.45
Viplaix	30.4
Chazemais	29.1
Saint-Léger-sur-Vouzance	18.18
Besson	47.16
Ferrières-sur-Sichon	38.58
Treteau	31.28
Saint-Bonnet-Tronçais	27.98
Ainay-le-Château	24.07
Braize	20.95
Vaumas	34.88
Valigny	21.18
Saint-Rémy-en-Rollat	20.84
Montilly	22.09
Arpheuilles-Saint-Priest	20.02
Saint-Bonnet-de-Four	18.73
Chamblet	20.5
Paray-le-Frésil	37.3
Le Brethon	44.61
Le Mayet-de-Montagne	29.03
Beaune-d'Allier	24.2
Thionne	26.96
Gouise	23.12
Bressolles	23.38
Montoldre	18.9
Saint-Loup	17.62
Le Bouchaud	22.55
Gipcy	27.57
Saint-Victor	23.22
Neuilly-le-Réal	46.97
Saint-Christophe	28.02
Mercy	28.8
Chambérat	28.37
Cindré	22.63
Bellerive-sur-Allier	18.97
Périgny	27.22
Barrais-Bussolles	25.34
Saint-Prix	21.75
Blomard	22.37
Luneau	27.27
Saint-Martin-des-Lais	18.25
Courçais	26.51
Saint-Pierre-Laval	24.03
Marcillat-en-Combraille	35.21
Saint-Didier-la-Forêt	33.59
Durdat-Larequille	24.45
Gennetines	39.14
Busset	36.96
Échassières	23.4
Châtelperron	20.8
Villefranche-d'Allier	39.63
Brugheas	26.81
Saint-Martinien	25.48
Le Breuil	34.55
Saint-Pourçain-sur-Sioule	35.67
Sazeret	17.94
Vernusse	19.55
Droiturier	22.07
Hérisson	32.57
Molles	26.89
Saint-Gérand-de-Vaux	40.08
Varennes-sur-Tèche	18.73
Le Veurdre	21.16
Nassigny	18.32
Deneuille-les-Mines	24.88
Bellenaves	34.88
Treignat	28.94
Noyant-d'Allier	21.05
Bagneux	24.87
Saint-Voir	25.12
Le Theil	28.92
Le Donjon	37.02
Montbeugny	32.65
Commentry	20.96
La Chapelle	21.1
Isserpent	26.31
Saint-Désiré	41.89
Montcombroux-les-Mines	23.42
Vieure	29.81
Saint-Aubin-le-Monial	21.63
Monétay-sur-Loire	31.26
Bert	24.15
Saint-Angel	25.27
Treban	25.63
Laféline	23.1
Quinssaines	25.37
Ygrande	52.71
Venas	32.15
Vaux	18.1
Prémilhat	21.12
Chapeau	33.42
Laprugne	34.61
Nizerolles	17.57
Villeneuve-sur-Allier	26.3
Verneix	30.87
Gannay-sur-Loire	32.29
Audes	28.26
Molinet	25.98
Saint-Didier-en-Donjon	32.92
Châtel-de-Neuvre	19.34
Saint-Léon	33.62
Lurcy-Lévis	71.42
Meillard	25.48
Murat	20.07
Château-sur-Allier	27.75
Ronnet	19.88
Target	26.47
Mazirat	20.26
Pouzy-Mésangy	35.04
Saint-Léopardin-d'Augy	39.59
Saint-Hilaire	20.64
Maillet	26.61
Lenax	28.25
Agonges	24.1
Saint-Clément	25.98
Saint-Étienne-de-Vicq	19.22
Saint-Plaisir	52.54
Lapalisse	33.01
Saint-Sauvier	31.47
Cosne-d'Allier	25.29
Chirat-l'Église	18.48
Voussac	34.46
Saint-Pourçain-sur-Besbre	32.99
Diou	24.89
Broût-Vernet	31.71
La Chapelaude	28.6
Lalizolle	23.72
Châtel-Montagne	36.81
Bizeneuille	29.75
Terjat	17.74
Aurouër	27.06
Couzon	19.85
Cusset	31.93
Monestier	29.68
Saint-Gérand-le-Puy	19.55
Trévol	40.84
Le Vilhain	26.37
Lusigny	44.55
Chavenon	17.47
Trézelles	18.14
La Celle	31.2
Coulanges	23.96
Saint-Sornin	19.44
Couleuvre	53.83
Ébreuil	23.22
Le Pin	21.78
La Chabanne	20
Saint-Nicolas-des-Biefs	28.9
Chassenard	25.12
Bessay-sur-Allier	34.6
Louroux-Bourbonnais	33.02
Toulon-sur-Allier	38.69
Chézy	36.53
Thiel-sur-Acolin	57.71
Tronget	31.06
Rocles	21.66
Bresnay	23.13
Sauvagny	19.41
Cérilly	70.55
Contigny	17.93
Paray-sous-Briailles	22.18
Saint-Caprais	20.14
Varennes-sur-Allier	24.1
Franchesse	40.24
Dompierre-sur-Besbre	45.63
Chevagnes	49.78
Pierrefitte-sur-Loire	25.36
Tortezais	24.11
Marcenat	18.07
La Robine-sur-Galabre	45.91
Turriers	19.86
Rougon	35.83
Blieux	56.8
Valbelle	32.99
Saint-Jeannet	21.14
Quinson	28.11
Mées	65.4
La Mure-Argens	34.73
Villeneuve	25.55
La Rochette	18.8
Vaumeilh	25.52
Entrages	22.61
Seyne	84.27
Marcoux	32.17
Colmars	81.82
Châteauneuf-Miravail	19.7
Forcalquier	42.76
Vachères	23.42
Saint-Julien-d'Asse	25.6
Mirabeau	18.22
Entrevaux	60.37
Puimichel	36.81
Faucon-du-Caire	19.93
Saint-Geniez	38.94
Le Castellet	18.87
Enchastrayes	44.19
Claret	21.04
Le Chaffaut-Saint-Jurson	36.2
Revest-du-Bion	43.45
La Rochegiron	30.11
Clumanc	53.68
Demandolx	20.37
Thuiles	32.8
Saint-Étienne-les-Orgues	48.42
Ongles	31.46
Montagnac-Montpezat	34.18
La Palud-sur-Verdon	81.26
Saint-Vincent-les-Forts	22.82
Tartonne	44.88
Val-de-Chalvagne	32.57
Entrepierres	47.79
Meyronnes	40.59
Thorame-Basse	97.72
Montsalier	23.81
Allemagne-en-Provence	32.99
Montfuron	18.88
Saint-Michel-l'Observatoire	27.78
Soleilhas	34.53
Larche	68.86
Pierrevert	27.9
Volx	19.52
Saint-Paul-sur-Ubaye	205.55
Le Castellard-Mélan	25.74
Clamensane	23.73
L'Escale	20.36
Château-Arnoux-Saint-Auban	18.34
L'Hospitalet	19.35
Le Vernet	23.05
Le Lauzet-Ubaye	66.26
Barrême	37.05
Cruis	36.47
Jausiers	107.73
Mane	22
Esparron-de-Verdon	34.2
Simiane-la-Rotonde	67.86
Montclar	23.38
Estoublon	33.85
Puimoisson	35.44
La Motte-du-Caire	27.27
Riez	40
Bras-d'Asse	26.1
Redortiers	45.77
Allos	116.65
Moriez	37.18
Moustiers-Sainte-Marie	87.97
Mison	31.72
Peyruis	23.23
Verdaches	22.92
Ubraye	35.65
La Bréole	39.66
Thoard	43.69
Saint-Benoît	21.03
Beynes	41.24
Valernes	28.49
Malijai	26.56
Lurs	22.48
Auzet	34.53
Châteauneuf-Val-Saint-Donat	21.1
Mallefougasse-Augès	19.71
Reillanne	38.55
Allons	41.71
Castellane	117.79
Volonne	24.61
Montlaux	19.75
Oraison	38.42
Saint-André-les-Alpes	47.46
Vergons	45.73
Sigonce	19.97
Chaudon-Norante	37.48
Barles	59.05
Limans	20.97
Méolans-Revel	127.74
Lardiers	30.08
Authon	40.16
Prads-Haute-Bléone	165.64
Mézel	21.36
Uvernet-Fours	135.44
Faucon-de-Barcelonnette	17.42
Valensole	127.77
Corbières	19.06
Le Brusquet	22.25
Le Caire	17.63
Sisteron	50.25
La Javie	37.27
Noyers-sur-Jabron	56.58
Lambruisse	21.78
La Condamine-Châtelard	56.08
Saint-Jurs	33.59
Banon	39.81
Venterol	22.75
Castellet-lès-Sausses	53.91
Manosque	56.73
Beaujeu	45.68
Beauvezer	26.98
Le Fugeret	28.38
Selonnet	29.55
Senez	70.27
Saint-Martin-de-Brômes	21.09
Roumoules	26.04
Brunet	28.47
Draix	23.04
Hautes-Duyes	22.84
Saint-Vincent-sur-Jabron	30.2
Champtercier	18.31
Céreste	32.54
Méailles	32.74
Entrevennes	29.81
Digne-les-Bains	117.07
Thorame-Haute	108.35
Peyroules	33.34
Revest-des-Brousses	22.95
Gréoux-les-Bains	69.46
Bayons	125.75
Barras	20.8
Saint-Pons	32.06
Curbans	28.88
Villars-Colmars	40.59
Omergues	34.22
Annot	29.8
Majastres	29.85
Sourribes	19.75
Risoul	30.34
Veynes	42.6
Montmaur	48.77
Rabou	26.56
La Roche-des-Arnauds	53.75
Barcillonnette	19.51
La Bâtie-Neuve	27.99
Montgenèvre	40.07
Manteyer	25.63
Cervières	109.68
Vallouise	68.58
Saint-Étienne-en-Dévoluy	67.87
Saint-Chaffrey	25.88
Saint-Julien-en-Beauchêne	59.43
Saint-Firmin	22.39
Val-des-Prés	44.77
Champoléon	98.54
Saint-Crépin	46.3
Montmorin	25.86
Ristolas	82.18
Arvieux	72.62
La Chapelle-en-Valgaudémar	108.02
Orcières	98.27
Pelvoux	76.23
Saint-Véran	44.75
Embrun	36.39
Eygliers	30.04
Champcella	30.25
Châteauroux-les-Alpes	92.84
Crots	53.84
Savournon	39.23
Jarjayes	22.67
Réotier	22.33
Avançon	22.57
Gap	110.43
Savines-le-Lac	25.13
Aspres-sur-Buëch	42.65
Ceillac	96.05
Villar-Loubière	22.63
Guillestre	51.29
Le Monêtier-les-Bains	97.87
Ribeyret	17.87
Sigottier	25.33
Bruis	25.15
Saint-André-de-Rosans	36.61
Puy-Saint-Vincent	22.98
Saint-Sauveur	24.18
La Roche-de-Rame	40.53
Agnières-en-Dévoluy	32.46
La Grave	126.91
Château-Ville-Vieille	66.9
Upaix	23.26
Névache	191.93
La Salle-les-Alpes	35.42
Molines-en-Queyras	53.62
Montbrand	25.03
L'Argentière-la-Bessée	64.55
La Beaume	29.64
Le Saix	22.15
Le Glaizil	21.93
La Motte-en-Champsaur	52.8
Châteauneuf-de-Chabre	23.9
Saint-Martin-de-Queyrières	55.52
La Cluse	40.15
Bréziers	30.35
Saint-Clément-sur-Durance	25.06
Barret-sur-Méouge	26.72
Trescléoux	18.68
Lazer	21.98
Laragne-Montéglin	23.51
Sigoyer	24.38
Châteauneuf-d'Oze	26.23
Serres	18.57
Montjay	27
Montclus	21.25
Orres	74.79
Orpierre	27.57
Aspremont	18.52
Saint-Jean-Saint-Nicolas	37.17
Freissinières	88.21
Saint-Genis	18.32
La Piarre	21.67
Esparron	24.11
L'Épine	33.47
Saint-Maurice-en-Valgodemard	36.37
Aiguilles	40.16
Saint-André-d'Embrun	38.63
Saint-Pierre-d'Argençon	18.81
Chorges	53.34
Abriès	77.13
Ventavon	42.69
Éourres	26.47
Villar-Saint-Pancrace	42.53
La Faurie	31.44
Le Noyer	21.5
Rosans	30.39
Saint-Disdier	45.89
Ribiers	36.55
Chanousse	20.32
Villar-d'Arêne	77.51
Ancelle	50.66
Briançon	28.07
Réallon	71.4
Crévoux	56.26
Vars	92.2
Vence	39.23
Grasse	44.44
Levens	29.85
Tourrettes-sur-Loup	29.28
Auvare	18.27
Péone	48.59
Roquefort-les-Pins	21.53
Saint-Dalmas-le-Selvage	81.03
Utelle	67.97
La Tour	36.7
La Bollène-Vésubie	35.57
Valbonne	18.97
Puget-Théniers	21.45
Saint-Martin-d'Entraunes	40.05
Sauze	27.77
Puget-Rostang	22.46
Entraunes	81.45
Saint-Sauveur-sur-Tinée	32.28
Fontan	49.61
Sospel	62.39
La Brigue	91.77
Moulinet	41.07
Roquestéron-Grasse	23.98
Briançonnet	24.32
Contes	19.47
Valderoure	25.34
Escragnolles	25.48
Pierrefeu	22.27
Andon	54.3
Belvédère	75.41
Malaussène	19.48
Beuil	75.65
Antibes	26.48
Rigaud	32.54
Cannes	19.62
Villeneuve-Loubet	19.6
Isola	97.98
La Penne	18.08
Châteauneuf-d'Entraunes	29.91
Saint-Vallier-de-Thiey	50.68
Mougins	25.64
Saorge	86.78
Rimplas	24.95
Coursegoules	40.98
Peille	43.16
Thiéry	22.24
Clans	37.79
Cagnes-sur-Mer	17.95
Gréolières	52.67
La Croix-sur-Roudoule	30.06
Roubion	27.26
Roquebillière	25.92
Bézaudun-les-Alpes	21.44
Saint-Auban	42.54
Le Mas	32.15
Nice	71.92
Séranon	23.28
Saint-Martin-Vésubie	97.13
Ilonse	40.59
Lucéram	65.52
Lantosque	44.76
Daluis	40.03
Caussols	27.39
Tende	177.47
Le Broc	18.65
Ascros	17.74
Guillaumes	87.02
Venanson	17.98
Roure	40.3
Toudon	18.56
Villeneuve-d'Entraunes	28.2
Breil-sur-Roya	81.31
Villars-sur-Var	25.27
Pierlas	31.31
Cuébris	23.1
Saint-Cézaire-sur-Siagne	30.02
Cipières	38.15
Saint-Étienne-de-Tinée	173.81
Valdeblore	94.16
Mandelieu-la-Napoule	31.37
Gourdon	22.53
Coucouron	23.89
Thueyts	21.78
Beaumont	19.16
Gilhoc-sur-Ormèze	20.74
Saint-André-de-Cruzières	19.81
Saint-Laurent-du-Pape	20.1
Saint-Péray	24.05
Silhac	22.71
Boffres	30.1
Saint-Pierre-Saint-Jean	23.62
Alboussière	18.39
Saint-Symphorien-de-Mahun	19.32
Villeneuve-de-Berg	24.61
Banne	32.68
Saint-Genest-Lachamp	23.09
Sainte-Eulalie	22.11
Valvignères	29.78
Borée	27.67
Grospierres	27.3
Saint-Sauveur-de-Cruzières	24.84
Genestelle	21.43
Saint-Martin-de-Valamas	19.98
Saint-Priest	19.15
Saint-Alban-d'Ay	23.73
Vanosc	26.1
Satillieu	32.82
Le Teil	26.59
Bidon	28.93
Saint-Fortunat-sur-Eyrieux	22.07
Valgorge	26.36
Vallon-Pont-d'Arc	28.62
Lagorce	69.49
Mayres	30.07
Saint-Marcel-d'Ardèche	36.12
Berrias-et-Casteljau	26.42
Rochessauve	17.62
Lamastre	25.45
Arcens	18.55
Saint-Basile	17.85
Mazan-l'Abbaye	44.79
Vernoux-en-Vivarais	30.55
Vals-les-Bains	19.2
Borne	32.01
Malarce-sur-la-Thines	37.34
Cros-de-Géorand	43.39
Viviers	34.15
Berzème	18.36
Saint-Remèze	42.69
Saint-Montan	33.18
Préaux	22.33
Issarlès	18.44
Saint-Pierre-sur-Doux	21.19
Orgnac-l'Aven	21.84
Dornas	17.63
Sanilhac	20.95
Le Béage	32.83
Saint-Vincent-de-Barrès	19.1
Sablières	38.98
Saint-Clément	19.55
Burzet	38.06
La Souche	31.52
Barnas	26.51
Gras	56.68
Malbosc	21.43
Saint-Martial	36.18
Saint-Maurice-d'Ibie	23.3
Chomérac	18.94
Tournon-sur-Rhône	21.01
Jaujac	24.27
Roiffieux	19.52
Labastide-sur-Bésorgues	17.29
Saint-Félicien	21.44
Saint-Jean-Roure	23.99
Saint-Pierreville	20.56
Astet	34.45
Balazuc	18.9
Mirabel	19.9
Saint-Étienne-de-Lugdarès	50.34
Devesset	29.24
Désaignes	50.72
Saint-Agrève	48.56
Lablachère	26.38
Rompon	22.03
Rochemaure	24.33
Laboule	17.45
Vesseaux	18.71
Saint-Thomé	19.65
Vans	31.09
Pailharès	19.69
Meysse	19.18
Lavillatte	18.6
Sagnes-et-Goudoulet	25.02
Issanlas	28.4
Annonay	21.2
Saint-Barthélemy-Grozon	19.4
Rochecolombe	21.5
Montselgues	35.87
Labastide-de-Virac	23.32
Beaume	17.76
Pranles	29.49
Gravières	18.52
Bourg-Saint-Andéol	43.74
Gilhac-et-Bruzac	30.94
Montpezat-sous-Bauzon	27.23
Empurany	18.94
Saint-Martin-sur-Lavezon	23.54
Saint-André-en-Vivarais	20.48
Rochepaule	33.34
Saint-Alban-Auriolles	17.57
Saint-Cirgues-en-Montagne	21.78
Saint-Barthélemy-le-Plain	19.08
Alba-la-Romaine	30.46
Saint-Julien-Vocance	26.42
Gluiras	25.1
Toulaud	34.73
Mézilhac	26.66
Vagnas	23.83
Baix	17.39
Lespéron	24.99
Lachapelle-Graillouse	20.48
Lanarce	22.37
Mars	18.69
Saint-Laurent-les-Bains	26.76
Beaulieu	25.47
Nozières	21.79
Saint-Victor	31.88
Nouart	17.73
Donchery	27.36
Exermont	18.29
Ménil-Lépinois	18.01
Leffincourt	18.02
Sévigny-la-Forêt	26.13
Thilay	36.04
Belleville-et-Châtillon-sur-Bar	21.21
Voncq	19.87
Chaumont-Porcien	35.97
Regniowez	18.27
Banogne-Recouvrance	19.01
Saulces-Champenoises	22.64
Viel-Saint-Remy	22.63
Avançon	20.99
Manre	18.5
Puilly-et-Charbeaux	18.29
Sery	18.57
Le Chesne	23.87
Haybes	28.05
Signy-l'Abbaye	62.03
Saint-Étienne-à-Arnes	29.56
Givet	18.41
Thin-le-Moutier	39.72
Château-Porcien	17.31
Buzancy	22.67
Juniville	26.2
Monthermé	32.33
Rocquigny	36.85
Chémery-sur-Bar	22.87
Omont	17.96
Hargnies	42.24
Saint-Fergeux	25.5
Gespunsart	21.02
Hautes-Rivières	31.34
Beaumont-en-Argonne	31.05
Charleville-Mézières	31.44
Sévigny-Waleppe	24.11
Rumigny	17.38
Fumay	37.56
Aussonce	19.14
Matton-et-Clémency	18.32
Rocroi	50.41
Revin	38.42
Saint-Pierremont	19.77
Rethel	18.58
Francheval	19.6
Bogny-sur-Meuse	23.16
Mazures	36.14
Saulces-Monclin	20.23
Raucourt-et-Flaba	21.83
Vireux-Wallerand	21.07
Hannogne-Saint-Rémy	18.09
La Neuville-en-Tourne-à-Fuy	27.34
Vouziers	27.8
Olizy-Primat	21.35
Mouzon	34.43
Harcy	19.15
Tailly	39.31
Landres-et-Saint-Georges	20.43
Tagnon	23.97
Villers-Cernay	22.15
Neuville-lez-Beaulieu	35.92
Vendresse	43.22
Perthes	23.41
Grandpré	28.56
Signy-le-Petit	38.72
Cauroy	17.46
Semide	37.04
Blanchefosse-et-Bay	20.47
Le Mont-Dieu	18.72
Asfeld	22.19
Suc-et-Sentenac	31.69
Ventenac	19.62
Le Bosc	25.57
Montségur	37.16
Esplas-de-Sérou	34.13
Dun	41.41
Soulan	23.76
Fabas	23.04
Balaguères	17.84
Lézat-sur-Lèze	40.13
Montjoie-en-Couserans	29.63
Ax-les-Thermes	30.26
Mérens-les-Vals	80.12
Alzen	17.87
Cazavet	17.93
Massat	44.71
Mazères	44.04
Rivèrenert	28.81
Saint-Lary	33.91
Oust	18.97
Bethmale	31.61
Montégut-Plantaurel	18.95
Savignac-les-Ormeaux	28.31
Rabat-les-Trois-Seigneurs	26.96
Mirepoix	47.28
Auzat	162.74
Boussenac	26
Orlu	70.79
Montferrier	51.79
La Bastide-de-Sérou	43.62
L'Hospitalet-près-l'Andorre	26.12
Pailhès	21.52
Bonac-Irazein	38.13
Lercoul	19.01
Lescure	25.8
Fougax-et-Barrineuf	31.48
Brassac	24.33
Saverdun	61.47
Sentenac-d'Oust	18.38
Saint-Paul-de-Jarrat	22.51
Prades	28.97
Couflens	56.26
Ascou	35.59
Sorgeat	18.92
Aulus-les-Bains	52.24
Bélesta	26.94
Saint-Girons	19.13
Foix	19.32
Biert	23.51
Sentein	59.18
Camarade	27.68
Serres-sur-Arget	17.73
Artigat	23.9
Seix	86.78
Pamiers	45.85
Betchat	22
Perles-et-Castelet	17.77
Mijanès	39.95
Le Port	49.87
Saurat	44.29
Carla-Bayle	35.52
Sainte-Croix-Volvestre	19.66
Ustou	98.34
Montbel	17.36
Penne	21.57
Montaut	35.03
Le Mas-d'Azil	39.36
Gestiès	27.46
Ganac	20.19
Quérigut	36.4
Luzenac	26.43
Miglos	18.76
Bordes-sur-Lez	50.46
Moulis	36.55
*/

-- 10 - requete

SELECT
    d.departement_nom,
    d.departement_code,
    SUM(v.ville_population_2012) AS population_totale
FROM departement AS d
INNER JOIN villes_france_free AS v
    ON d.departement_code = v.ville_departement
GROUP BY
    d.departement_id,
    d.departement_nom,
    d.departement_code
HAVING SUM(v.ville_population_2012) > 2000000
ORDER BY population_totale DESC;

/*
Nord	59	2565600
Paris	75	2211000
*/