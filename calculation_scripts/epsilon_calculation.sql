SELECT ABS(SUM(detection_type = 0) - SUM(detection_type = 1)) / IF(SUM(detection_type = 0) > 1, SUM(detection_type = 0), 1) AS epsilon
FROM occupancy_detections;