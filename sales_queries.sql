-- Sales Data Analysis: SQL praktika
-- SQLite ilə işləyir. sales.csv, customers.csv, products.csv fayllarını
-- əvvəlcə DB Browser for SQLite və ya uyğun alətlə cədvəllərə import et.

-- 1. Bütün sifarişləri göstər
SELECT * FROM sales;

-- 2. Yalnız Baku regionunun sifarişləri
SELECT *
FROM sales
WHERE region = 'Baku';

-- 3. Ümumi satış məbləği
SELECT SUM(amount) AS total_sales
FROM sales;

-- 4. Sifariş sayı və orta sifariş məbləği
SELECT COUNT(*) AS order_count,
       ROUND(AVG(amount), 2) AS average_order
FROM sales;

-- 5. Regionlar üzrə satış (GROUP BY)
SELECT region, ROUND(SUM(amount), 2) AS total_sales
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- 6. Məhsullar üzrə satış
SELECT product, SUM(quantity) AS units_sold,
       ROUND(SUM(amount), 2) AS total_sales
FROM sales
GROUP BY product
ORDER BY total_sales DESC;

-- 7. Yalnız ümumi satışı 10000-dən çox olan regionlar (HAVING)
SELECT region, SUM(amount) AS total_sales
FROM sales
GROUP BY region
HAVING SUM(amount) > 10000
ORDER BY total_sales DESC;

-- 8. JOIN: sifarişləri müştəri məlumatı ilə birləşdir
SELECT s.order_id, s.order_date, c.customer_name, s.region, s.amount
FROM sales AS s
INNER JOIN customers AS c
    ON s.customer_id = c.customer_id;

-- 9. JOIN: sifarişləri məhsul kateqoriyası ilə birləşdir
SELECT s.order_id, s.product, p.category, s.quantity, s.amount
FROM sales AS s
LEFT JOIN products AS p
    ON s.product = p.product;

-- 10. Unikal regionlar
SELECT DISTINCT region
FROM sales;

-- 11. Ən yüksək məbləğli 5 sifariş
SELECT order_id, customer_name, product, amount
FROM sales
ORDER BY amount DESC
LIMIT 5;
