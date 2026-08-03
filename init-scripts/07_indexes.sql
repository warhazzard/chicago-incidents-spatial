CREATE INDEX incident_geom_idx ON incidents USING GIST(incident_loc);

CREATE INDEX wards_geom_idx ON wards USING GIST(ward_boundary);