-- Profiling checks (SQLite/MySQL style)
SELECT source_feed, COUNT(*) AS records, SUM(counterparty_lei IS NULL) AS missing_lei FROM trades GROUP BY source_feed;
SELECT currency, COUNT(*) FROM trades WHERE currency NOT IN ('INR','USD','AUD','GBP','EUR') GROUP BY currency;
SELECT trade_id, COUNT(*) c FROM trades GROUP BY trade_id HAVING c>1;
