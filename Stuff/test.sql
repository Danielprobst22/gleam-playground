SELECT
    group_id,
    signal_id,
    time_bucket(INTERVAL '5 minutes', data_chunk_timestamp) AS window_star,
    COUNT(*) AS values_in_window,
    MIN(data_chunk_timestamp) AS min_timestamp,
    MAX(data_chunk_timestamp) AS max_timestamp,
    MIN(plain_value) AS min_plain_value,
    MAX(plain_value) AS max_plain_value,
    AVG(plain_value) AS avg_plain_value,
FROM 'example.parquet'
WHERE signal_type LIKE 'plain'
GROUP BY group_id, signal_id, window_start
ORDER BY group_id, signal_id, window_start;