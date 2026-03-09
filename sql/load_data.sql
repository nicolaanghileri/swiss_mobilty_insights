USE swiss_mobility_insights;

LOAD DATA LOCAL INFILE '/voller/pfad/kantone.csv'
INTO TABLE kanton
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(kanton_id, kanton_name);

LOAD DATA LOCAL INFILE '/voller/pfad/gemeinde.csv'
INTO TABLE gemeinde
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(gemeinde_id, kanton_id, gemeinde_name);

LOAD DATA LOCAL INFILE '/voller/pfad/oev_mit_gemeinde.csv'
INTO TABLE oev_haltestelle
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(haltestellen_no, y_koord, x_koord, haltestellen_name, bahnknoten, bahnlinie_anz, trambus_anz, seilbahn_anz, a_intervall, b_intervall, hst_kat, @gemeinde_id)
SET gemeinde_id = NULLIF(@gemeinde_id, '');

LOAD DATA LOCAL INFILE '/voller/pfad/volkszaehlung_mit_gemeinde.csv'
INTO TABLE volkszaehlung
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(reli, e_koord, n_koord, anzahl_personen, klasse, @gemeinde_id)
SET gemeinde_id = NULLIF(@gemeinde_id, '');