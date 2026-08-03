# Project 1: Incident-Area Explorer

## Overview
This project ingests raw 311 Service Requests (CSV) and Ward Boundaries (GeoJSON) for the City of Chicago, transforms them into strict spatial data types using an ELT architecture, and executes Point-in-Polygon spatial joins to uncover business insights.

## Key Insights
- **Ward 41** has the highest volume of incidents (7,817).
- The overwhelming majority of these incidents (2,786) are requests for **Water Lead Test Kits**.

## Architecture & ELT Pipeline
1. **Extract/Load:** 
   - `COPY` loads 233,898 raw CSV rows into a pure-TEXT `staging_incidents` table.
   - `ogr2ogr` loads GeoJSON into `staging_wards_raw`.
2. **Transform:**
   - `05_transform_data.sql`: Casts text to strict ENUMs (`task_status`) and constructs PostGIS `Point` geometries (`ST_MakePoint`), explicitly filtering out 713 corrupted records with missing coordinates.
   - `06_transform_wards.sql`: Moves MultiPolygons into the curated `wards` schema.
3. **Optimize:**
   - GiST spatial indexes were applied to both tables, reducing spatial join execution time from 22.4 seconds (Sequential Scan) to milliseconds (Index Scan).

## Reproducing the Environment

### 1. Bring up the Database
```bash
docker compose up -d
```
*Note: The `init-scripts/` directory is mapped to `/docker-entrypoint-initdb.d/` and will automatically execute `02_schema.sql` on first boot.*

### 2. Run the ELT Pipeline
Execute the scripts in the following order:
```bash
# Staging
docker compose exec -T db psql -U admin -d chicago_incidents < init-scripts/03_staging_tables.sql
docker compose exec -T db psql -U admin -d chicago_incidents < init-scripts/04_load_data.sql
docker compose exec -T db ogr2ogr -f "PostgreSQL" PG:"dbname=chicago_incidents user=admin password=admin" "//data/raw/WARDS_2015_20260724.geojson" -nln staging_wards_raw

# Transformation
docker compose exec -T db psql -U admin -d chicago_incidents < init-scripts/05_transform_data.sql
docker compose exec -T db psql -U admin -d chicago_incidents < init-scripts/06_transform_wards.sql

# Optimization
docker compose exec -T db psql -U admin -d chicago_incidents < init-scripts/07_indexes.sql
```

### 3. Run Analytical Queries
```bash
docker compose exec -T db psql -U admin -d chicago_incidents < queries/01_incidents_per_ward.sql
docker compose exec -T db psql -U admin -d chicago_incidents < queries/02_ward_41_analysis.sql
```
