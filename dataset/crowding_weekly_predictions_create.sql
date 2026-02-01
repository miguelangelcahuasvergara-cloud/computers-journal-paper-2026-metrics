CREATE TABLE crowding_weekly_predictions (
    id INT NOT NULL AUTO_INCREMENT,
    routeCode VARCHAR(12) NOT NULL,
    projection JSON NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);