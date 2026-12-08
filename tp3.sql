-- 1 - requete

SELECT *
FROM client
WHERE prenom = 'Muriel'
AND password = SHA1('test11');

/*
11	Muriel	Dupuis	muriel@example.com	Paris	100c4e57374fc998e57164d4c0453bd3a4876a58
					
*/

-- 2 - requete

SELECT nom
FROM commande_ligne
GROUP BY nom
HAVING COUNT(DISTINCT commande_id) > 1;

/*
Produit 00
Produit 07
Produit 12
Produit 2E
Produit 3C
Produit 52
Produit 67
Produit 6D
Produit 78
Produit 8A
Produit 93
Produit 95
Produit C4
Produit D6
Produit D9
Produit DD
Produit DE
Produit E1
Produit FC
*/

-- 3 - requete

SELECT
    nom,
    GROUP_CONCAT(DISTINCT commande_id ORDER BY commande_id) AS commandes
FROM commande_ligne
GROUP BY nom
HAVING COUNT(DISTINCT commande_id) > 1;

/*
Produit 00	5,14
Produit 07	4,10
Produit 12	12,18
Produit 2E	16,46
Produit 3C	31,36
Produit 52	15,42
Produit 67	15,17,26
Produit 6D	23,29,40,41
Produit 78	2,4
Produit 8A	23,41
Produit 93	28,47
Produit 95	22,32
Produit C4	20,46
Produit D6	7,33
Produit D9	3,7
Produit DD	20,25
Produit DE	32,48
Produit E1	6,22
Produit FC	10,21
*/

-- 4 - requete

UPDATE commande_ligne
SET prix_total = quantite * prix_unitaire

/*
3	417	15:40:27	UPDATE commande_ligne
 SET prix_total = quantite * prix_unitaire	0 row(s) affected
 Rows matched: 120  Changed: 0  Warnings: 0	0.000 sec
*/

-- 5 - requete

SELECT
    c.id AS commande_id,
    c.date_achat,
    cl.prenom,
    cl.nom,
    SUM(l.prix_total) AS montant_total
FROM commande c
INNER JOIN client cl
    ON c.client_id = cl.id
INNER JOIN commande_ligne l
    ON c.id = l.commande_id
GROUP BY
    c.id,
    c.date_achat,
    cl.prenom,
    cl.nom
ORDER BY c.id;

/*
1	2019-01-01	Arnaude	Vallee	508.6299819946289
2	2019-01-03	Gustave	Collin	370.700008392334
3	2019-01-04	Muriel	Dupuis	132.3699951171875
4	2019-01-07	Olivier	Riou	2090.1800079345703
5	2019-01-08	Patrick	Saunier	954.2200012207031
6	2019-01-09	Lucas	Jung	764.3699951171875
7	2019-01-10	Valentin	Vespasien	1111.6400451660156
8	2019-01-11	Lucas	Jung	1000.0800170898438
9	2019-01-11	Christiane	Riou	1129.300048828125
10	2019-01-13	Fabrice	Foucher	1063.1699950695038
11	2019-01-14	Emilien	Camus	97
12	2019-01-15	Manon	Durand	482.4499816894531
13	2019-01-16	Amaury	Payet	451.94000244140625
14	2019-01-16	Olivier	Riou	1223.3200073242188
15	2019-01-17	Gustave	Collin	1646.3099975585938
16	2019-01-18	Maris	Buisson	136.39999389648438
17	2019-01-19	Manon	Durand	1285.8099975585938
18	2019-01-20	Patrick	Saunier	1061.9199676513672
19	2019-01-21	Gustave	Collin	907.2000122070312
20	2019-01-22	Patrick	Saunier	1169.1499938964844
21	2019-01-23	Patrick	Saunier	510.0699920654297
22	2019-01-25	Maris	Buisson	1928.5899677276611
23	2019-01-27	Emilien	Camus	995.7600631713867
24	2019-01-29	Christiane	Riou	238.99000358581543
25	2019-02-01	Manon	Durand	472.8200149536133
26	2019-02-02	Maurice	Huet	784
27	2019-02-02	Muriel	Dupuis	362.80998039245605
28	2019-02-03	Muriel	Dupuis	673.6500091552734
29	2019-02-04	Arnaude	Vallee	1255.0800018310547
30	2019-02-05	Joachim	Leon	114.4000015258789
31	2019-02-05	Lucas	Jung	751.6399841308594
32	2019-02-06	Gustave	Collin	700.9599952697754
33	2019-02-07	Amaury	Payet	441.84998321533203
34	2019-02-08	Valentin	Vespasien	810.199951171875
35	2019-02-08	Firmin	Marais	93.68000030517578
36	2019-02-09	Fabrice	Foucher	554.7000122070312
37	2019-02-09	Joachim	Leon	185.2800064086914
38	2019-02-10	Armel	Vigneron	567.1300048828125
39	2019-02-11	Maurice	Huet	1398.0599975585938
40	2019-02-12	Valentin	Vespasien	856.1400146484375
41	2019-02-12	Valentin	Vespasien	573.0199966430664
42	2019-02-13	Emilien	Camus	719.5400085449219
43	2019-02-14	Jacinthe	Langlois	620.6799926757812
44	2019-02-15	Jacinthe	Langlois	1321.9100036621094
45	2019-02-16	Lucas	Jung	592.3199882507324
46	2019-02-17	Christiane	Riou	1518.109977722168
47	2019-02-18	Armel	Vigneron	611.5200004577637
48	2019-02-19	Valentin	Vespasien	2637.1799926757812
*/

-- 6 - requete

UPDATE commande c
SET cache_prix_total = (
    SELECT SUM(l.prix_total)
    FROM commande_ligne l
    WHERE l.commande_id = c.id
);

/*
15:41:57	SELECT     c.id AS commande_id,     c.date_achat,     cl.prenom,     cl.nom,     SUM(l.prix_total) AS montant_total FROM commande c INNER JOIN client cl     ON c.client_id = cl.id INNER JOIN commande_ligne l     ON c.id = l.commande_id GROUP BY     c.id,     c.date_achat,     cl.prenom,     cl.nom ORDER BY c.id LIMIT 0, 1000	48 row(s) returned	0.000 sec / 0.000 sec

15:42:48	UPDATE commande c SET cache_prix_total = (     SELECT SUM(l.prix_total)     FROM commande_ligne l     WHERE l.commande_id = c.id )	48 row(s) affected Rows matched: 48  Changed: 48  Warnings: 0	0.031 sec
*/

-- 7 - requete

SELECT
    DATE_FORMAT(date_achat, '%Y-%m') AS mois,
    SUM(cache_prix_total) AS montant_global
FROM commande
GROUP BY DATE_FORMAT(date_achat, '%Y-%m')
ORDER BY mois;

/*
2019-01	21259.5701751709
2019-02	18616.68003845215
*/

-- 8 - requete

SELECT
    cl.id,
    cl.prenom,
    cl.nom,
    SUM(c.cache_prix_total) AS montant_total
FROM client cl
INNER JOIN commande c
    ON cl.id = c.client_id
GROUP BY
    cl.id,
    cl.prenom,
    cl.nom
ORDER BY montant_total DESC
LIMIT 10;

/*
2	Valentin	Vespasien	5988.179931640625
17	Patrick	Saunier	3695.3599243164062
3	Gustave	Collin	3625.1701049804688
6	Olivier	Riou	3313.5
7	Lucas	Jung	3108.4100341796875
12	Christiane	Riou	2886.4000396728516
9	Manon	Durand	2241.080047607422
8	Maurice	Huet	2182.06005859375
15	Maris	Buisson	2064.989959716797
13	Jacinthe	Langlois	1942.5900268554688
*/

-- 9 - requete

SELECT
    date_achat,
    SUM(cache_prix_total) AS montant_total
FROM commande
GROUP BY date_achat
ORDER BY date_achat;

/*
2019-01-01	508.6299743652344
2019-01-03	370.70001220703125
2019-01-04	132.3699951171875
2019-01-07	2090.179931640625
2019-01-08	954.219970703125
2019-01-09	764.3699951171875
2019-01-10	1111.6400146484375
2019-01-11	2129.3800659179688
2019-01-13	1063.1700439453125
2019-01-14	97
2019-01-15	482.4499816894531
2019-01-16	1675.2600708007812
2019-01-17	1646.31005859375
2019-01-18	136.39999389648438
2019-01-19	1285.81005859375
2019-01-20	1061.919921875
2019-01-21	907.2000122070312
2019-01-22	1169.1500244140625
2019-01-23	510.07000732421875
2019-01-25	1928.5899658203125
2019-01-27	995.7600708007812
2019-01-29	238.99000549316406
2019-02-01	472.82000732421875
2019-02-02	1146.8099670410156
2019-02-03	673.6500244140625
2019-02-04	1255.0799560546875
2019-02-05	866.0400161743164
2019-02-06	700.9600219726562
2019-02-07	441.8499755859375
2019-02-08	903.8799514770508
2019-02-09	739.9800109863281
2019-02-10	567.1300048828125
2019-02-11	1398.06005859375
2019-02-12	1429.1600341796875
2019-02-13	719.5400390625
2019-02-14	620.6799926757812
2019-02-15	1321.9100341796875
2019-02-16	592.3200073242188
2019-02-17	1518.1099853515625
2019-02-18	611.52001953125
2019-02-19	2637.179931640625
*/

-- 10 - requete

ALTER TABLE commande
ADD COLUMN category INT;

/*
3	423	15:46:54	ALTER TABLE commande
 ADD COLUMN category INT	0 row(s) affected
 Records: 0  Duplicates: 0  Warnings: 0	0.047 sec
*/

-- 11 - requete

UPDATE commande
SET category = CASE
    WHEN cache_prix_total < 200 THEN 1
    WHEN cache_prix_total <= 500 THEN 2
    WHEN cache_prix_total <= 1000 THEN 3
    ELSE 4
END;

/*
3	424	15:48:00	UPDATE commande
 SET category = CASE
     WHEN cache_prix_total < 200 THEN 1
     WHEN cache_prix_total <= 500 THEN 2
     WHEN cache_prix_total <= 1000 THEN 3
     ELSE 4
 END	48 row(s) affected
 Rows matched: 48  Changed: 48  Warnings: 0	0.015 sec
*/

-- 12 - requete

CREATE TABLE commande_category (
    category INT PRIMARY KEY,
    description VARCHAR(255) NOT NULL
);

/*
15:48:41	CREATE TABLE commande_category (     category INT PRIMARY KEY,     description VARCHAR(255) NOT NULL )	0 row(s) affected	0.078 sec
*/

-- 13 - requete

INSERT INTO commande_category (category, description)
VALUES
(1, 'Commande inférieure à 200 euros'),
(2, 'Commande comprise entre 200 et 500 euros'),
(3, 'Commande supérieure à 500 et inférieure ou égale à 1000 euros'),
(4, 'Commande supérieure à 1000 euros');

/*
3	426	15:49:25	INSERT INTO commande_category (category, description)
 VALUES
 (1, 'Commande inférieure à 200 euros'),
 (2, 'Commande comprise entre 200 et 500 euros'),
 (3, 'Commande supérieure à 500 et inférieure ou égale à 1000 euros'),
 (4, 'Commande supérieure à 1000 euros')	4 row(s) affected
 Records: 4  Duplicates: 0  Warnings: 0	0.016 sec
*/

-- 14 - requete n°1

DELETE l
FROM commande_ligne l
INNER JOIN commande c
    ON l.commande_id = c.id
WHERE c.date_achat < '2019-02-01';

/*
3	427	15:51:08	DELETE l
 FROM commande_ligne l
 INNER JOIN commande c
     ON l.commande_id = c.id
 WHERE c.date_achat < '2019-02-01'	58 row(s) affected	0.031 sec
*/

-- 14 - requete n°2

DELETE FROM commande
WHERE date_achat < '2019-02-01';

/*
3	428	15:52:55	DELETE FROM commande
 WHERE date_achat < '2019-02-01'	24 row(s) affected	0.031 sec
*/