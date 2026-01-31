WITH latencias_procesamiento AS (
  SELECT
    TIMESTAMPDIFF(
      MICROSECOND,
      detection_processing_started_at,
      detection_processing_finished_at
    ) / 1000 AS latency_ms
  FROM occupancy_detections
),
ranked AS (
  SELECT
    latency_ms,
    ROW_NUMBER() OVER (ORDER BY latency_ms) AS rn,
    COUNT(*)       OVER ()             AS total_count
  FROM latencias_procesamiento
)
SELECT
  latency_ms AS p95_procesamiento_4h_ms
FROM ranked
WHERE rn = CEIL(0.95 * total_count);