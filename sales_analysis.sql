SELECT * FROM `awesome chocolates`.sales
where amount > 2000 and boxes < 100 ;

SELECT people.salesperson , people.spid, Count(sales.Amount) as total_shipments from `awesome chocolates`.people
left join `awesome chocolates`.sales
on people.spid = sales.SPID and SaleDate >= '2022-01-01' and SaleDate < '2022-02-01'
group by people.salesperson, people.spid ;

SELECT products.pid, products.Product, SUM(sales.boxes) AS total_boxes_sold
FROM `awesome chocolates`.products
INNER JOIN `awesome chocolates`.sales ON products.PID = sales.pid
WHERE sales.PID IN ('P01', 'P06')
GROUP BY products.pid, products.Product
ORDER BY total_boxes_sold DESC;

SELECT products.pid, products.Product, SUM(sales.boxes) AS total_boxes_sold
FROM `awesome chocolates`.products
INNER JOIN `awesome chocolates`.sales ON products.PID = sales.pid
WHERE SaleDate >= '2022-02-01' AND SaleDate < '2022-02-08'
GROUP BY products.pid, products.Product
ORDER BY total_boxes_sold DESC
LIMIT 1;

SELECT * FROM `awesome chocolates`.sales
WHERE Customers < 100 AND Boxes < 100;

SELECT people.Salesperson, people.spid
FROM `awesome chocolates`.people
LEFT JOIN `awesome chocolates`.sales ON people.spid = sales.spid
AND SaleDate >= '2022-01-01' AND SaleDate < '2022-01-08'
WHERE Amount >= 1;

SELECT people.Salesperson, people.spid, COUNT(sales.amount) AS total_shipments
FROM `awesome chocolates`.people
LEFT JOIN `awesome chocolates`.sales ON people.spid = sales.spid
AND SaleDate >= '2022-01-01' AND SaleDate < '2022-01-08'
WHERE sales.spid IS NULL
GROUP BY people.Salesperson, people.spid;

SELECT DATE_FORMAT(SaleDate, '%Y-%m') AS shipment_month, COUNT(*) AS total_shipments_over_1000_boxes
FROM `awesome chocolates`.sales
WHERE Boxes > 1000
GROUP BY DATE_FORMAT(SaleDate, '%Y-%m');

SELECT DATE_FORMAT(SaleDate, '%Y-%m') AS sale_date,
SUM(CASE WHEN HOUR(SaleDate) >= 9 THEN 1 ELSE 0 END) AS shipments_after_nine
FROM `awesome chocolates`.sales
WHERE GeoID = 'G4' AND Boxes >= 1
GROUP BY DATE_FORMAT(SaleDate, '%Y-%m');

SELECT DATE_FORMAT(SaleDate, '%Y-%m') AS sale_date,
CASE
WHEN GeoID = 'G1' THEN 'India'
WHEN GeoID = 'G5' THEN 'Australia'
END AS country, SUM(boxes) AS total_chocolate_boxes
FROM `awesome chocolates`.sales
WHERE GeoID = 'G1' OR GeoID = 'G5'
GROUP BY DATE_FORMAT(SaleDate, '%Y-%m'), country;
