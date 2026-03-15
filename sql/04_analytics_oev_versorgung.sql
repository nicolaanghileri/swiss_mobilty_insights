SELECT 
    g.name AS gemeinde_name,
    k.name AS kanton_name,
    COUNT(v.id) AS anzahl_rasterpunkte,
    SUM(v.anzahl_personen) AS gesamtbevoelkerung,
    AVG(v.anzahl_personen) AS durchschnitt_personen_pro_raster,
    
    -- Bevölkerungsdichte pro km² (Rasterpunkte sind 100x100m = 0.01 km²)
    SUM(v.anzahl_personen) / (COUNT(v.id) * 0.01) AS bevoelkerungsdichte_pro_km2,
    
    -- Anzahl ÖV-Haltestellen in der Gemeinde
    COUNT(DISTINCT h.id) AS anzahl_haltestellen,
    
    -- Verhältnis Bevölkerung pro Haltestelle (je höher, desto schlechter versorgt)
    CASE 
        WHEN COUNT(DISTINCT h.id) = 0 THEN 999999
        ELSE SUM(v.anzahl_personen) / COUNT(DISTINCT h.id)
    END AS personen_pro_haltestelle,
    
    -- Durchschnittliche Haltestellenkategorie (1=beste, höher=schlechter)
    AVG(h.hst_kat) AS avg_haltestellen_qualitaet,
    
    -- Durchschnittliches Intervall der Haltestellen (Minuten, NULL wenn keine)
    AVG(h.a_intervall) AS avg_intervall_minuten

FROM gemeinde g
    INNER JOIN kanton k 
        ON g.kanton_id = k.id
    INNER JOIN volkszaehlung v 
        ON v.gemeinde_id = g.id
    LEFT JOIN oev_haltestelle h 
        ON h.gemeinde_id = g.id

WHERE 
    v.anzahl_personen > 0

GROUP BY 
    g.id, g.name, k.name

HAVING 
    -- Nur Gemeinden mit relevanter Bevölkerung
    SUM(v.anzahl_personen) > 500
    AND (
        -- Keine Haltestelle ODER sehr schlechte Versorgung
        COUNT(DISTINCT h.id) = 0 
        OR SUM(v.anzahl_personen) / COUNT(DISTINCT h.id) > 1000
    )

ORDER BY 
    -- Primär: schlechteste Versorgung (meiste Personen pro Haltestelle)
    personen_pro_haltestelle DESC,
    -- Sekundär: höchste Bevölkerungsdichte
    bevoelkerungsdichte_pro_km2 DESC

LIMIT 20;