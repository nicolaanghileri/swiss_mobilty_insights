import geopandas as gpd

# Dateien
BOUNDARIES_FILE = "Daten/swiss_boundaries_3d.gpkg"
BOUNDARIES_LAYER = "tlm_hoheitsgebiet"
OUTPUT_CSV = "gemeinden.csv"

# Layer laden
gemeinden = gpd.read_file(BOUNDARIES_FILE, layer=BOUNDARIES_LAYER)

# Nur relevante Spalten behalten und umbenennen
gemeinden_csv = (
    gemeinden[["bfs_nummer", "name"]]
    .drop_duplicates()
    .rename(columns={
        "bfs_nummer": "gemeinde_id",
        "name": "gemeinde_name"
    })
    .sort_values("gemeinde_id")
)

# Exportieren
gemeinden_csv.to_csv(OUTPUT_CSV, index=False)

print(f"Gespeichert: {OUTPUT_CSV}")
print(gemeinden_csv.head())
print(f"Anzahl Gemeinden: {len(gemeinden_csv)}")