CREATE TABLE occupancy_detections (
  id bigint NOT NULL AUTO_INCREMENT,
  bus_code varchar(255) NOT NULL,
  created_at datetime(6) NOT NULL,
  detection_processing_finished_at datetime(6) DEFAULT NULL,
  detection_processing_started_at datetime(6) NOT NULL,
  detection_received_at datetime(6) NOT NULL,
  detection_sended_at datetime(6) NOT NULL,
  detection_type tinyint NOT NULL,
  center_control_operator_code varchar(255) DEFAULT NULL,
  organization_code varchar(255) DEFAULT NULL,
  route_code varchar(255) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=8195 DEFAULT CHARSET=utf8mb3;