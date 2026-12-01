INSERT INTO opcua_data (node_id, value, status_code, quality)
VALUES ('3_TT075', 72.45, 0, 'Good');

SELECT node_id, value, timestamp, quality
FROM opcua_data
ORDER BY timestamp DESC
LIMIT 10;
