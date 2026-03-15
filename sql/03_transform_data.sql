-- 03_transform_data.sql
-- Transformation: Ungültige gemeinde_id = 0 auf NULL setzen
-- (Entstanden durch Leerzeichen in der CSV bei Punkten ausserhalb von Gemeinden)

UPDATE volkszaehlung 
SET gemeinde_id = NULL 
WHERE gemeinde_id = 0;

UPDATE oev_haltestelle 
SET gemeinde_id = NULL 
WHERE gemeinde_id = 0;