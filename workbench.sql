-- Compare today with a forecast
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.panels (id TEXT PRIMARY KEY, actual BIGINT, forecast BIGINT);

INSERT INTO unishop.panels VALUES ('Roof', 48, 45), ('Shed', 18, 22), ('Deck', 12, 12);

SELECT id, actual, forecast
FROM unishop.panels
ORDER BY id;

SELECT id, forecast - actual AS gap
FROM unishop.panels
WHERE actual < forecast;
