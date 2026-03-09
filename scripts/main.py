import pandas as pd
import geopandas as gpd
from shapely.geometry import Point


# =========================
# 1) Dateipfade
# =========================
OEV_CSV = "Daten/oev_haltestellen.csv"
VOLK_CSV = "Daten/volkszaehlung.csv"
BOUNDARIES_FILE = "Daten/swiss_boundaries_3d.gpkg"
BOUNDARIES_LAYER = "tlm_hoheitsgebiet"

OUTPUT_OEV = "oev_mit_gemeinde.csv"
OUTPUT_VOLK = "volkszaehlung_mit_gemeinde.csv"


# =========================
# 2) Hilfsfunktionen
# =========================
def csv_to_gdf(df: pd.DataFrame, x_col: str, y_col: str, crs: str) -> gpd.GeoDataFrame:
    geometry = [Point(xy) for xy in zip(df[x_col], df[y_col])]
    return gpd.GeoDataFrame(df.copy(), geometry=geometry, crs=crs)


def read_csv_safe(path: str, sep: str, encoding: str = "latin1") -> pd.DataFrame:
    df = pd.read_csv(path, sep=sep, encoding=encoding)
    print(f"{path} geladen: {len(df)} Zeilen")
    print("Spalten:", df.columns.tolist())
    return df


# =========================
# 3) Gemeindegrenzen laden
# =========================
gemeinden = gpd.read_file(BOUNDARIES_FILE, layer=BOUNDARIES_LAYER)
gemeinden = gemeinden[["bfs_nummer", "geometry"]]

print("Boundary CRS:", gemeinden.crs)
print("Anzahl Gemeinden:", len(gemeinden))


# =========================
# 4) CSVs laden
# =========================
oev_df = read_csv_safe(OEV_CSV, sep=";", encoding="latin1")
volk_df = read_csv_safe(VOLK_CSV, sep=",", encoding="latin1")


# =========================
# 5) Punkte erzeugen
# =========================
csv_crs = "EPSG:2056"

# OEV: bei dir scheint so zu funktionieren
oev_gdf = csv_to_gdf(oev_df, x_col="Y_Koord", y_col="X_Koord", crs=csv_crs)

# Volkszählung: so hat es vorher funktioniert
volk_gdf = csv_to_gdf(volk_df, x_col="e_koord", y_col="n_koord", crs=csv_crs)


# =========================
# 6) CRS angleichen
# =========================
if oev_gdf.crs != gemeinden.crs:
    oev_gdf = oev_gdf.to_crs(gemeinden.crs)

if volk_gdf.crs != gemeinden.crs:
    volk_gdf = volk_gdf.to_crs(gemeinden.crs)


# =========================
# 7) Spatial Join
# =========================
oev_joined = gpd.sjoin(
    oev_gdf,
    gemeinden,
    how="left",
    predicate="intersects"
).drop(columns=["index_right"], errors="ignore")

volk_joined = gpd.sjoin(
    volk_gdf,
    gemeinden,
    how="left",
    predicate="within"
).drop(columns=["index_right"], errors="ignore")


print("OEV mit Gemeinde:", oev_joined["bfs_nummer"].notna().sum(), "von", len(oev_joined))
print("VOLK mit Gemeinde:", volk_joined["bfs_nummer"].notna().sum(), "von", len(volk_joined))


# =========================
# 8) Nur relevante Output-Spalten
# =========================
oev_output_cols = [col for col in oev_df.columns if col in oev_joined.columns] + ["bfs_nummer"]
volk_output_cols = [col for col in volk_df.columns if col in volk_joined.columns] + ["bfs_nummer"]

oev_result = oev_joined[oev_output_cols].rename(columns={"bfs_nummer": "gemeinde_id"})
volk_result = volk_joined[volk_output_cols].rename(columns={"bfs_nummer": "gemeinde_id"})

oev_result["gemeinde_id"] = oev_result["gemeinde_id"].astype("Int64")
volk_result["gemeinde_id"] = volk_result["gemeinde_id"].astype("Int64")


# =========================
# 9) Output speichern
# =========================
oev_result.to_csv(OUTPUT_OEV, index=False)
volk_result.to_csv(OUTPUT_VOLK, index=False)

print(f"Gespeichert: {OUTPUT_OEV}")
print(f"Gespeichert: {OUTPUT_VOLK}")
