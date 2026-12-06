DROP TABLE rentals;
DROP TABLE bikes;
DROP TABLE stations;
CREATE TABLE stations(
    station_id INT PRIMARY KEY,
    station_name VARCHAR2(30) UNIQUE,
    neighborhood CHAR(15),
    dock_capacity INT CHECK(dock_capacity > 0) NOT NULL
);
CREATE TABLE bikes(
    bike_id INT PRIMARY KEY,
    bike_code CHAR(6) UNIQUE NOT NULL,
    bike_type char(9) CHECK(bike_type IN ('standard', 'electric', 'cargo')),
    bike_status VARCHAR2(15) DEFAULT 'available' CHECK(bike_status in ('available', 'rented', 'maintenance')) NOT NULL,
    current_station_id INT REFERENCES stations(station_id)
);
CREATE TABLE rentals(
    rental_id INT PRIMARY KEY,
    bike_id INT REFERENCES bikes(bike_id) NOT NULL,
    start_station_id INT REFERENCES stations(station_id) NOT NULL,
    rider_email VARCHAR2(100) NOT NULL,
    started_at DATE,
    fare_amount DECIMAL(10, 2) CHECK(fare_amount >= 0)
);

ALTER TABLE bikes
    ADD last_service_date DATE;
ALTER TABLE rentals
    ADD rider_name VARCHAR2(50);
ALTER TABLE stations
    MODIFY station_name VARCHAR2(50) NOT NULL;

INSERT INTO stations(station_id, station_name, neighborhood, dock_capacity)
VALUES (1023, 'Piata Unirii', 'Cetate', 10);
INSERT INTO stations(station_id, station_name, neighborhood, dock_capacity)
VALUES (2030, 'Spitalul Judetean', 'Govandari', 20);
INSERT INTO stations(station_id, station_name, neighborhood, dock_capacity)
VALUES (1250, 'Scoala de Beton', 'Muncitoresc', 40);
INSERT INTO bikes(bike_id, bike_code, bike_type, bike_status, current_station_id, last_service_date)
VALUES (1001, 'BKS-01', 'standard', 'available', 1023, DATE '2026-11-30');
INSERT INTO bikes(bike_id, bike_code, bike_type, bike_status, current_station_id, last_service_date)
VALUES (2001, 'BKE-02', 'electric', 'rented', 1250, DATE '2026-12-1');
INSERT INTO bikes(bike_id, bike_code, bike_type, bike_status, current_station_id, last_service_date)
VALUES (2361, 'BKS-23', 'standard', 'maintenance', 1250, DATE '2026-12-3');
INSERT INTO bikes(bike_id, bike_code, bike_type, bike_status, current_station_id, last_service_date)
VALUES (4315, 'BKC-15', 'cargo', 'rented', 2030, DATE '2026-10-23');
INSERT INTO bikes(bike_id, bike_code, bike_type, bike_status, current_station_id, last_service_date)
VALUES (2222, 'BKC-22', 'cargo', 'available', 1023, DATE '2026-9-30');
INSERT INTO bikes(bike_id, bike_code, bike_type, bike_status, current_station_id, last_service_date)
VALUES (2314, 'BKE-14', 'electric', 'maintenance', 2030, DATE '2026-9-1');
INSERT INTO rentals(rental_id, bike_id, start_station_id, rider_email, rider_name, started_at, fare_amount)
VALUES (25194, 1001, 1023, 'ionpopescu23@gmail.com', 'Ion Popescu', DATE '2026-12-26', 12.50);
INSERT INTO rentals(rental_id, bike_id, start_station_id, rider_email, rider_name, started_at, fare_amount)
VALUES (22469, 2001, 2030, 'anagradinaru45@gmail.com', 'Ana Gradinaru', DATE '2026-12-14', 3.90);
INSERT INTO rentals(rental_id, bike_id, start_station_id, rider_email, rider_name, started_at, fare_amount)
VALUES (46845, 4315, 1023, 'andradaenache@yahoo.com', 'Andrada Enache', DATE '2026-12-1', 4.50);
INSERT INTO rentals(rental_id, bike_id, start_station_id, rider_email, rider_name, started_at, fare_amount)
VALUES (45846, 2361, 1250, 'marcelpop1234@gmail.com', 'Marcel Pop', DATE '2026-12-23', 7.98);
INSERT INTO rentals(rental_id, bike_id, start_station_id, rider_email, rider_name, started_at, fare_amount)
VALUES (32489, 2314, 2030, 'cameliaavram34@yahoo.com', 'Camelia Avram', DATE '2026-12-31', 10.76);

SELECT * FROM bikes;
SELECT bike_code, bike_type, bike_status FROM bikes WHERE(bike_type = 'electric');
SELECT * FROM rentals WHERE(fare_amount >= 5) ORDER BY fare_amount DESC;
SELECT * FROM rentals WHERE(rider_email LIKE '%@yahoo.com');
