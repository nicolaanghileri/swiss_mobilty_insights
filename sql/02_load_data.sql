USE swiss_mobility_insights;

SET FOREIGN_KEY_CHECKS = 0;

LOAD DATA LOCAL INFILE 'C:/Users/labadmin/Documents/GitHub/swiss_mobilty_insights/data/processed/kantone.csv'
INTO TABLE kanton
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(id, name);

LOAD DATA LOCAL INFILE 'C:/Users/labadmin/Documents/GitHub/swiss_mobilty_insights/data/processed/gemeinde.csv'
INTO TABLE gemeinde
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(id, kanton_id, name);

LOAD DATA LOCAL INFILE 'C:/Users/labadmin/Documents/GitHub/swiss_mobilty_insights/data/processed/oev_mit_gemeinde.csv'
INTO TABLE oev_haltestelle
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(id, y_koord, x_koord, haltestellen_name, bahnknoten, bahnlinie_anz, trambus_anz, seilbahn_anz, a_intervall, b_intervall, hst_kat, @gemeinde_id)
SET gemeinde_id = NULLIF(@gemeinde_id, '');

LOAD DATA LOCAL INFILE 'C:/Users/labadmin/Documents/GitHub/swiss_mobilty_insights/data/processed/volkszaehlung_mit_gemeinde.csv'
INTO TABLE volkszaehlung
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(id, e_koord, n_koord, anzahl_personen, klasse, @gemeinde_id)
SET gemeinde_id = NULLIF(@gemeinde_id, '');

SET FOREIGN_KEY_CHECKS = 1;