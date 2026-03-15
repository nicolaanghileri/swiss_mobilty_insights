-- ============================================
-- 1. EXECUTION PLAN VOR OPTIMIERUNG
-- ============================================
EXPLAIN SELECT 
    g.name, k.name,
    SUM(v.anzahl_personen),
    COUNT(DISTINCT h.id)
FROM gemeinde g
    INNER JOIN kanton k ON g.kanton_id = k.id
    INNER JOIN volkszaehlung v ON v.gemeinde_id = g.id
    LEFT JOIN oev_haltestelle h ON h.gemeinde_id = g.id
WHERE v.anzahl_personen > 0
GROUP BY g.id, g.name, k.name;

-- ============================================
-- 2. INDEXE ERSTELLEN
-- ============================================
CREATE INDEX idx_vz_gemeinde  ON volkszaehlung(gemeinde_id);
CREATE INDEX idx_vz_personen  ON volkszaehlung(anzahl_personen);
CREATE INDEX idx_oev_gemeinde ON oev_haltestelle(gemeinde_id);
CREATE INDEX idx_gem_kanton   ON gemeinde(kanton_id);

-- ============================================
-- 3. EXECUTION PLAN NACH OPTIMIERUNG
-- ============================================
EXPLAIN SELECT 
    g.name, k.name,
    SUM(v.anzahl_personen),
    COUNT(DISTINCT h.id)
FROM gemeinde g
    INNER JOIN kanton k ON g.kanton_id = k.id
    INNER JOIN volkszaehlung v ON v.gemeinde_id = g.id
    LEFT JOIN oev_haltestelle h ON h.gemeinde_id = g.id
WHERE v.anzahl_personen > 0
GROUP BY g.id, g.name, k.name;