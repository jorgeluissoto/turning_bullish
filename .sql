SELECT 
    *
FROM
    spy_close_price_5y;

WITH ma AS (
SELECT date, close, 
ROUND(AVG(close) OVER (
	ORDER BY date ROWS BETWEEN 49 PRECEDING AND CURRENT ROW),2)AS avg_50_day,
ROUND(AVG(close) OVER (
	ORDER BY date ROWS BETWEEN 199 PRECEDING AND CURRENT ROW),2)AS avg_200_day
FROM spy_close_price_5y
)

SELECT date, close,
	avg_50_day,
    avg_200_day,
    CASE
		WHEN avg_50_day > avg_200_day AND LAG(avg_50_day) OVER (ORDER BY date) <= LAG(avg_200_day) OVER (ORDER BY date) THEN 1
        ELSE 0
        END AS golden_cross
FROM ma
ORDER BY date;
