DROP TABLE IF EXISTS staging_incidents;

CREATE TABLE staging_incidents (
    sr_number TEXT, sr_type TEXT, sr_short_code TEXT, created_department TEXT,
    owner_department TEXT, status TEXT, origin TEXT, created_date TEXT,
    last_modified_date TEXT, closed_date TEXT, street_address TEXT, city TEXT,
    state TEXT, zip_code TEXT, street_number TEXT, street_direction TEXT,
    street_name TEXT, street_type TEXT, duplicate TEXT, legacy_record TEXT,
    legacy_sr_number TEXT, parent_sr_number TEXT, community_area TEXT, ward TEXT,
    electrical_district TEXT, electricity_grid TEXT, police_sector TEXT,
    police_district TEXT, police_beat TEXT, precinct TEXT, sanitation_division_days TEXT,
    created_hour TEXT, created_day_of_week TEXT, created_month TEXT, x_coordinate TEXT,
    y_coordinate TEXT, latitude TEXT, longitude TEXT, location TEXT
);



