-- EXPLAIN ANALYZE 
SELECT w.ward_name, COUNT(*) AS incident_count
FROM incidents i 
JOIN wards w ON ST_Contains(w.ward_boundary, i.incident_loc)
GROUP BY w.ward_name
ORDER BY incident_count DESC; 