import geopandas as gpd

BOUNDARIES_FILE = "raw_data/swiss_boundaries_3d.gpkg"
BOUNDARIES_LAYER = "tlm_hoheitsgebiet"
OUTPUT_CSV = "gemeinden.csv"

gemeinden = gpd.read_file(BOUNDARIES_FILE, layer=BOUNDARIES_LAYER)

gemeinden_csv = (
    gemeinden[["bfs_nummer", "kantonsnummer", "name"]]
    .dropna(subset=["bfs_nummer", "kantonsnummer", "name"])
    .drop_duplicates()
    .rename(columns={
        "bfs_nummer": "gemeinde_id",
        "kantonsnummer": "kanton_id",
        "name": "gemeinde_name"
    })
    .sort_values("gemeinde_id")
)

gemeinden_csv["gemeinde_id"] = gemeinden_csv["gemeinde_id"].astype("Int64")
gemeinden_csv["kanton_id"] = gemeinden_csv["kanton_id"].astype("Int64")

gemeinden_csv.to_csv(OUTPUT_CSV, index=False)

print(f"Gespeichert: {OUTPUT_CSV}")
print(gemeinden_csv.head())
print("Anzahl Gemeinden:", len(gemeinden_csv))