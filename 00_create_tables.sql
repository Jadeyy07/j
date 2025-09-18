CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS postgis_raster;

CREATE TABLE barangay (
  id SERIAL PRIMARY KEY,
  name TEXT,
  geom geometry(MULTIPOLYGON, 4326)
);

CREATE TABLE shelters (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  address TEXT,
  capacity INTEGER,
  facilities JSONB,
  geom geometry(POINT, 4326)
);

CREATE TABLE roads (
  id BIGINT PRIMARY KEY,
  highway TEXT,
  condition TEXT,
  geom geometry(LINESTRING, 4326)
);

CREATE TABLE hazards (
  id SERIAL PRIMARY KEY,
  hazard_type TEXT,
  severity INTEGER,
  source TEXT,
  geom geometry(MULTIPOLYGON, 4326)
);

CREATE TABLE observations (
  id SERIAL PRIMARY KEY,
  obs_type TEXT,
  value DOUBLE PRECISION,
  timestamp TIMESTAMP WITH TIME ZONE DEFAULT now(),
  geom geometry(POINT, 4326),
  meta JSONB
);

CREATE TABLE blocked_roads (
  road_id BIGINT REFERENCES roads(id),
  blocked_from TIMESTAMP,
  blocked_to TIMESTAMP,
  reason TEXT
);
