WITH
  latencias AS (
    SELECT
      -- pedimos la diferencia en microsegundos...
      TIMESTAMPDIFF(
        MICROSECOND,
        detection_sended_at,
        detection_received_at
      ) / 1000 AS latency_ms
    FROM occupancy_detections
  ),
  ranked AS (
    SELECT
      latency_ms,
      ROW_NUMBER() OVER (ORDER BY latency_ms) AS rn,
      COUNT(*)         OVER ()             AS total_count
    FROM latencias
  )
SELECT
  latency_ms AS p95_ingesta_4h_ms
FROM ranked
-- buscamos la fila cuyo número sea el percentil 95
WHERE rn = CEIL(0.95 * total_count);