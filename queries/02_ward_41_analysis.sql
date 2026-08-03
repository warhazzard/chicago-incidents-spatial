SELECT w.ward_name, i.sr_type, COUNT(*) as service_request_type
FROM incidents i 
JOIN wards w ON ST_Contains(w.ward_boundary, i.incident_loc)
WHERE w.ward_name = '41'
GROUP BY w.ward_name, i.sr_type
ORDER BY service_request_type DESC
LIMIT 5; 