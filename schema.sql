-- ========================================
-- Schema for Air Quality & Energy Project
-- ========================================

-- Drop tables if they already exist (to avoid conflicts while testing)
DROP TABLE IF EXISTS fact_air_quality CASCADE;
DROP TABLE IF EXISTS fact_energy_consumption CASCADE;
DROP TABLE IF EXISTS dim_date CASCADE;
DROP TABLE IF EXISTS dim_location CASCADE;
DROP TABLE IF EXISTS dim_pollutant CASCADE;
DROP TABLE IF EXISTS dim_energy_source CASCADE;

-- ===========================
-- Dimension Tables
-- ===========================

-- Dates (shared across all facts)
CREATE TABLE dim_date (
    date_id SERIAL PRIMARY KEY,
    full_date DATE NOT NULL UNIQUE,
    year INT,
    month INT,
    day INT,
    weekday VARCHAR(10)
);

-- Locations (cities/countries from OpenAQ + Energy data)
CREATE TABLE dim_location (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100),
    country VARCHAR(100),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6)
);

-- Pollutants (OpenAQ parameters: pm25, pm10, no2, etc.)
CREATE TABLE dim_pollutant (
    pollutant_id SERIAL PRIMARY KEY,
    pollutant_name VARCHAR(50) UNIQUE,
    unit VARCHAR(20)
);

-- Energy Sources (Kaggle/EIA categories)
CREATE TABLE dim_energy_source (
    source_id SERIAL PRIMARY KEY,
    source_name VARCHAR(50) UNIQUE,  -- e.g. Coal, Solar, Wind, Nuclear
    renewable BOOLEAN
);

-- ===========================
-- Fact Tables
-- ===========================

-- Fact table for Air Quality measurements
CREATE TABLE fact_air_quality (
    aq_id SERIAL PRIMARY KEY,
    date_id INT REFERENCES dim_date(date_id),
    location_id INT REFERENCES dim_location(location_id),
    pollutant_id INT REFERENCES dim_pollutant(pollutant_id),
    value DECIMAL(10,2) NOT NULL
);

-- Fact table for Energy consumption
CREATE TABLE fact_energy_consumption (
    ec_id SERIAL PRIMARY KEY,
    date_id INT REFERENCES dim_date(date_id),
    location_id INT REFERENCES dim_location(location_id),
    source_id INT REFERENCES dim_energy_source(source_id),
    consumption_value DECIMAL(15,2) NOT NULL
);
