CREATE schema IF NOT EXISTS swiss_mobility_insights;

CREATE TABLE IF NOT EXISTS kanton (
    kanton_id INT PRIMARY KEY,
    kanton_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS gemeinde (
    gemeinde_id INT PRIMARY KEY,
    kanton_id INT NOT NULL,
    gemeinde_name VARCHAR(150) NOT NULL,
    CONSTRAINT fk_gemeinde_kanton
        FOREIGN KEY (kanton_id) REFERENCES kanton(kanton_id)
);

CREATE TABLE IF NOT EXISTS oev_haltestelle (
    haltestellen_no BIGINT PRIMARY KEY,
    gemeinde_id INT NULL,
    haltestellen_name VARCHAR(200) NOT NULL,
    y_koord DECIMAL(12,2) NOT NULL,
    x_koord DECIMAL(12,2) NOT NULL,
    bahnknoten TINYINT NOT NULL,
    bahnlinie_anz INT NOT NULL,
    trambus_anz INT NOT NULL,
    seilbahn_anz INT NOT NULL,
    a_intervall DECIMAL(10,2) NULL,
    b_intervall DECIMAL(10,2) NULL,
    hst_kat INT NULL,
    CONSTRAINT fk_oev_haltestelle_gemeinde
        FOREIGN KEY (gemeinde_id) REFERENCES gemeinde(gemeinde_id)
);

CREATE TABLE IF NOT EXISTSvolkszaehlung (
    reli BIGINT PRIMARY KEY,
    gemeinde_id INT NULL,
    e_koord INT NOT NULL,
    n_koord INT NOT NULL,
    anzahl_personen INT NOT NULL,
    klasse INT NULL,
    CONSTRAINT fk_volkszaehlung_gemeinde
        FOREIGN KEY (gemeinde_id) REFERENCES gemeinde(gemeinde_id)
);