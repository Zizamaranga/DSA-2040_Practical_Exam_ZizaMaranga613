SELECT 
    c.Country,
    strftime('%Y-Q%m', t.InvoiceDate) AS Quarter,
    SUM(f.TotalSales) AS TotalSales
FROM 
    SalesFact f
    JOIN CustomerDim c ON f.CustomerID = c.CustomerID
    JOIN TimeDim t ON f.TimeID = t.TimeID
GROUP BY 
    c.Country, Quarter
ORDER BY 
    c.Country, Quarter;

SELECT 
    strftime('%Y-%m', t.InvoiceDate) AS Month,
    f.TotalSales,
    f.Description
FROM 
    SalesFact f
    JOIN CustomerDim c ON f.CustomerID = c.CustomerID
    JOIN TimeDim t ON f.TimeID = t.TimeID
WHERE 
    c.Country = 'UK'
ORDER BY 
    Month;

SELECT 
    SUM(f.TotalSales) AS ElectronicsSales
FROM 
    SalesFact f
WHERE 
    f.Description LIKE '%electronic%';