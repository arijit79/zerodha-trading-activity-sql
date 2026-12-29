-- Zerodha Retail Trading Activity and Retention Analysis
-- Dialect: SQLite syntax shown, portable to MySQL with date functions adjusted.

-- 01_total_by_instrument_type
SELECT instrument_type, COUNT(*) AS records, ROUND(SUM(trade_value_inr),2) AS total_value, ROUND(AVG(trade_value_inr),2) AS avg_value FROM records GROUP BY instrument_type ORDER BY total_value DESC;

-- 02_flag_rate_by_instrument_type
SELECT instrument_type, ROUND(AVG(active_next_month)*100,2) AS flag_rate_pct FROM records GROUP BY instrument_type ORDER BY flag_rate_pct DESC;

-- 03_total_by_client_segment
SELECT client_segment, COUNT(*) AS records, ROUND(SUM(trade_value_inr),2) AS total_value FROM records GROUP BY client_segment ORDER BY total_value DESC;

-- 04_monthly_trend
SELECT substr(date,1,7) AS month, COUNT(*) AS records, ROUND(SUM(trade_value_inr),2) AS total_value, ROUND(AVG(active_next_month)*100,2) AS flag_rate_pct FROM records GROUP BY month ORDER BY month;

-- 05_rank_instrument_type
SELECT instrument_type, ROUND(SUM(trade_value_inr),2) AS total_value, RANK() OVER (ORDER BY SUM(trade_value_inr) DESC) AS value_rank FROM records GROUP BY instrument_type;

-- 06_secondary_bands
SELECT CASE WHEN trades_per_month < 25.8 THEN 'Low' WHEN trades_per_month < 38.9 THEN 'Mid' ELSE 'High' END AS band, COUNT(*) AS records, ROUND(AVG(active_next_month)*100,2) AS flag_rate_pct, ROUND(AVG(trade_value_inr),2) AS avg_value FROM records GROUP BY band;

