--  SOLUKI --

-- use marcia_case_db; --
use mdc_ch02;

-- 1: Show All Data In Each Of The Table--
SELECT * FROM CUSTOMER;
SELECT * FROM INVOICE;
SELECT * FROM INVOICE_ITEM;

-- 2: List The LastName, FirstName, Phone Of All Customers.--
SELECT LastName, FirstName, Phone
FROM CUSTOMER;

-- 3: List The LastName, FirstName Of Customers That There Names Start With Nikki--
SELECT LastName, FirstName, Phone
FROM CUSTOMER
WHERE FirstName like 'Nikki';

/*-- 4: List the LastName, FirstName, Phone, DateIn, and DateOut of all orders in excess
of $100.00. --*/
SELECT LastName, FirstName, Phone, DateIn, DateOut
FROM CUSTOMER, INVOICE
WHERE CUSTOMER.CustomerID = INVOICE.CustomerID
AND TotalAmount > 100.00;

/*-- 5: List the LastName, FirstName, and Phone of all customers whose first name starts
with ‘B’.*/--
SELECT LastName, FirstName, Phone
FROM CUSTOMER
WHERE FirstName like 'B%';

/*-- 6: List the LastName, FirstName, and Phone of all customers whose last name includes
the characters ‘cat’.*/
SELECT LastName, FirstName, Phone
FROM CUSTOMER
WHERE LastName like '%cat%';

/*7: List the LastName, FirstName, and Phone for all customers whose second and third
digits (from the left) of their phone number are 23. For example, any phone number
with an area code of “723” would meet the criteria.*/
SELECT LastName, FirstName, Phone
FROM CUSTOMER
WHERE Phone like '_23%';

-- 8: Determine the maximum and minimum TotalAmount. --
SELECT MAX(TotalAmount) as MaxTotal, MIN(TotalAmount) as MinimumTotal
FROM INVOICE;

-- 9: Determine the average TotalAmount.--
SELECT AVG(TotalAmount) as Average
FROM INVOICE;

-- 10: Count the number of customers.--
SELECT COUNT(*) as Total_customer
FROM CUSTOMER;

-- 11: Group customers by LastName and then by FirstName.--
SELECT LastName, FirstName
FROM CUSTOMER
GROUP BY LastName, FirstName;

-- 12: Count the number of customers having each combination of LastName and FirstName.--
SELECT LastName, FirstName, COUNT(*) AS TotalCustomers
FROM CUSTOMER
GROUP BY LastName, FirstName;

/*13: Show the LastName, FirstName, and Phone of all customers who have had an order
with TotalAmount greater than $100.00. Use a subquery. Present the results sorted by
LastName in ascending order and then FirstName in descending order.*/
SELECT LastName, FirstName, Phone
FROM CUSTOMER
WHERE CustomerID IN (
    SELECT CustomerID
    FROM INVOICE
    WHERE TotalAmount > 100.00
)
ORDER BY LastName ASC, FirstName DESC;

/*14: Show the LastName, FirstName, and Phone of all customers who have had an order
with TotalAmount greater than $100.00. Use a join, but do not use JOIN ON syntax.
Present results sorted by LastName in ascending order and then FirstName in descend-
ing order.*/
SELECT DISTINCT LastName, FirstName, Phone
FROM CUSTOMER, INVOICE
WHERE CUSTOMER.CustomerID = INVOICE.CustomerID
  AND TotalAmount > 100.00
ORDER BY LastName ASC, FirstName DESC;

/*15: Show the LastName, FirstName, and Phone of all customers who have had an order with
TotalAmount greater than $100.00. Use a join using JOIN ON syntax. Present results
sorted by LastName in ascending order and then FirstName in descending order.*/
SELECT DISTINCT LastName, FirstName, Phone
FROM CUSTOMER
JOIN INVOICE ON CUSTOMER.CustomerID = INVOICE.CustomerID
WHERE TotalAmount > 100.00
ORDER BY LastName ASC, FirstName DESC;

/*16: Show the LastName, FirstName, and Phone of all customers who have had an order
with an Item named ‘Dress Shirt’. Use a subquery. Present results sorted by LastName
in ascending order and then FirstName in descending order.*/
SELECT LastName, FirstName, Phone
FROM CUSTOMER
WHERE CustomerID IN (
    SELECT CustomerID
    FROM INVOICE
    WHERE InvoiceNumber IN (
        SELECT InvoiceNumber
        FROM INVOICE_ITEM
        WHERE Item = 'Dress Shirt'
    )
)
ORDER BY LastName ASC, FirstName DESC;

/*Show the LastName, FirstName, and Phone of all customers who have had an
order with an Item named ‘Dress Shirt’. Use a join, but do not use JOIN syntax. Present results sorted by LastName in ascending order and then First-
Name in descending order.*/
SELECT DISTINCT CUSTOMER.LastName, CUSTOMER.FirstName, CUSTOMER.Phone
FROM CUSTOMER, INVOICE, INVOICE_ITEM
WHERE CUSTOMER.CustomerID = INVOICE.CustomerID
  AND INVOICE.InvoiceNumber = INVOICE_ITEM.InvoiceNumber
  AND INVOICE_ITEM.Item = 'Dress Shirt'
ORDER BY CUSTOMER.LastName ASC, CUSTOMER.FirstName DESC;