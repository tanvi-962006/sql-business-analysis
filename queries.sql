USE Chinook;

SELECT c.Country, SUM(i.Total) AS TotalRevenue
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY c.Country
ORDER BY TotalRevenue DESC;

SELECT t.Name, SUM(il.Quantity) AS TotalSold
FROM Track t
JOIN InvoiceLine il ON t.TrackId = il.TrackId
GROUP BY t.Name
ORDER BY TotalSold DESC
LIMIT 5;

SELECT DATE_FORMAT(InvoiceDate, '%Y-%m') AS Month, 
       SUM(Total) AS Revenue
FROM Invoice
GROUP BY Month
ORDER BY Month;

SELECT CONCAT(c.FirstName, ' ', c.LastName) AS Customer,
       SUM(i.Total) AS TotalSpent,
       RANK() OVER (ORDER BY SUM(i.Total) DESC) AS SpendRank
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId;

SELECT InvoiceDate, Total,
       SUM(Total) OVER (ORDER BY InvoiceDate) AS RunningTotal
FROM Invoice;

SELECT CONCAT(c.FirstName, ' ', c.LastName) AS Customer,
       SUM(i.Total) AS TotalSpent,
       CASE 
           WHEN SUM(i.Total) > 40 THEN 'High'
           WHEN SUM(i.Total) > 20 THEN 'Medium'
           ELSE 'Low'
       END AS SpendCategory
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId;

WITH GenreByCountry AS (
    SELECT c.Country, g.Name AS Genre,
           SUM(il.Quantity) AS TotalSold,
           RANK() OVER (PARTITION BY c.Country 
                        ORDER BY SUM(il.Quantity) DESC) AS rk
    FROM Customer c
    JOIN Invoice i ON c.CustomerId = i.CustomerId
    JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
    JOIN Track t ON il.TrackId = t.TrackId
    JOIN Genre g ON t.GenreId = g.GenreId
    GROUP BY c.Country, g.Name
)
SELECT Country, Genre, TotalSold
FROM GenreByCountry
WHERE rk = 1;

SELECT CONCAT(e.FirstName, ' ', e.LastName) AS Employee,
       COUNT(i.InvoiceId) AS TotalSales,
       SUM(i.Total) AS Revenue
FROM Employee e
JOIN Customer c ON e.EmployeeId = c.SupportRepId
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY e.EmployeeId
ORDER BY Revenue DESC;

SELECT CONCAT(c.FirstName, ' ', c.LastName) AS Customer,
       MAX(i.InvoiceDate) AS LastPurchase
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId
HAVING MAX(i.InvoiceDate) < DATE_SUB(
    (SELECT MAX(InvoiceDate) FROM Invoice), INTERVAL 6 MONTH
);






