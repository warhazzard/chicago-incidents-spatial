INSERT INTO incidents (sr_number, sr_type, sr_status, created_date, incident_loc)
SELECT 
    sr_number,
    sr_type,
    status::task_status,
    created_date::TIMESTAMP,
    ST_setSRID(ST_MakePoint(longitude::FLOAT, latitude::FLOAT), 4326)
FROM staging_incidents
WHERE
    latitude IS NOT NULL
    AND longitude IS NOT NULL
    AND latitude != ''
    AND longitude != '';

