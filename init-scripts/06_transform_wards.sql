INSERT INTO wards (ward_id, ward_name, ward_boundary)
SELECT
    ward,
    ward,
    wkb_geometry 
FROM staging_wards_raw
WHERE
    ward IS NOT NULL;

    