CREATE TYPE task_status as ENUM ('Open', 'Closed', 'Completed');


CREATE TABLE incidents (
    sr_number VARCHAR(255) PRIMARY KEY,
    sr_type TEXT NOT NULL,
    sr_status task_status NOT NULL DEFAULT 'Open',
    created_date TIMESTAMP NOT NULL DEFAULT NOW(),
    incident_loc GEOMETRY(Point, 4326) NOT NULL
);


CREATE TABLE wards (
    ward_id VARCHAR(10) PRIMARY KEY,
    ward_name VARCHAR(100),
    ward_boundary GEOMETRY(MultiPolygon, 4326)
);