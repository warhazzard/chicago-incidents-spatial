COPY staging_incidents
FROM '/data/raw/311_service_requests_20260724.csv'
WITH (FORMAT csv, HEADER true);
