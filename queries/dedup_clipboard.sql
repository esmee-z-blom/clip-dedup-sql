WITH ranked AS (
  SELECT
    body,
    captured_at,
    ROW_NUMBER() OVER (PARTITION BY body ORDER BY captured_at DESC) AS rn
  FROM clipboard_history
)
SELECT body
FROM ranked
WHERE rn = 1
ORDER BY captured_at DESC;