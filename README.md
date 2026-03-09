# Swiss Mobility Insights

## Projektübersicht
Dieses Projekt analysiert den Zusammenhang zwischen **ÖV-Angebot** und **Bevölkerungsverteilung** in der Schweiz auf Gemeindeebene.

Dazu werden mehrere Datenquellen kombiniert:
- ÖV-Haltestellen
- Volkszählungsdaten
- swissBOUNDARIES3D für die räumliche Zuordnung zu Gemeinden

Die Punktdaten aus den CSV-Dateien werden per **Point-in-Polygon** den Gemeinden zugewiesen. Anschliessend werden die aufbereiteten Daten in eine relationale MySQL-Datenbank geladen und für Analysen sowie BI-Visualisierungen verwendet.

## Ziel
Ziel des Projekts ist es, Kennzahlen zur ÖV-Versorgung pro Gemeinde zu berechnen und Gemeinden hinsichtlich ihrer Versorgung im Verhältnis zur Bevölkerung zu vergleichen.

## Datenquellen
- `oev_haltestellen.csv`
- `volkszaehlung.csv`
- `swiss_boundaries_3d.gpkg`

## Projektstruktur
```text
swiss-mobility-insights/
├── README.md
├── requirements.txt
├── data/
│   ├── raw/
│   └── processed/
├── scripts/
├── sql/
└── docs/