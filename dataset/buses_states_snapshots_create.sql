CREATE TABLE buses_states_snapshots (
    id INT NOT NULL AUTO_INCREMENT,
    busCode VARCHAR(12),
    routeCode VARCHAR(12),
    centerControlOperatorCode VARCHAR(12),
    latitude DOUBLE,
    longitude DOUBLE,
    currentOccupancy INT,
    capacity INT,
    organizationCode VARCHAR(12),
    createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);