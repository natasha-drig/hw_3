-- Проверка данных
SELECT * FROM data_train LIMIT 10;
SELECT COUNT(*) AS rows_count FROM data_train;

-- Фильтрация WHERE
SELECT * FROM data_train WHERE price > 10000;
SELECT * FROM data_train WHERE airline = 'IndiGo';
SELECT * FROM data_train
WHERE source = 'Delhi' AND destination = 'Cochin';

-- Агрегатные функции
SELECT AVG(price) AS average_price FROM data_train;
SELECT SUM(price) AS total_price FROM data_train;
SELECT airline, COUNT(*) AS flights_count
FROM data_train
GROUP BY airline
ORDER BY flights_count DESC;

SELECT airline,
       COUNT(*) AS flights_count,
       AVG(price) AS average_price,
       SUM(price) AS total_price
FROM data_train
GROUP BY airline
ORDER BY flights_count DESC;
