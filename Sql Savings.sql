-- SELECT -> extracts data from a database 
-- UPDATE -> updates data in a database
-- DELETE -> deletes data from a database
-- INSERT INTO -> inserts new data into a database
-- CREATE DATABASE -> creates a new database
-- ALTER DATABASE -> modifies a table
-- DROP TABLE -> deletes a table
-- CREATE INDEX -> creates an index (search key)
-- DROP INDEX -> delets an index

USE sakila;

-- SELECT statement
-- SELECT column1, column2,.......
-- FROM table_name;
SELECT *
FROM film;

SELECT title, description
FROM film;




-- DISTINCT statement -> select distinct listings
-- SELECT DISTINCT column1, column2,.......
-- FROM table_name;
SELECT DISTINCT title
FROM film;

SELECT COUNT(DISTINCT district) AS totalDistricts -- Counts the total number of distinct districts
FROM address;





-- WHERE -> returns result under specific conditions
-- SELECT DISTINCT column1, column2,.......
-- FROM table_name
-- WHERE condition;
SELECT *
FROM customer
WHERE customer_id >= 80;
-- <> is used to express not equal, != can also be used 
SELECT *
FROM payment
WHERE amount BETWEEN 3 AND 5;

SELECT *
FROM country
WHERE country LIKE 'b%'; -- This means starts with b/B





-- ORDER BY -> sorts the result in order, ascending by default
-- SELECT DISTINCT column1, column2,.......
-- FROM table_name
-- ORDER BY column1, column2,.....;
SELECT *
FROM customer
ORDER BY first_name, last_name; -- This sorts by first_name first and then sorts last_name





-- AND Operator
-- SELECT DISTINCT column1, column2,.......
-- FROM table_name
-- WHERE condition1 AND condition2 AND condition3 .......;
SELECT *
FROM customer
WHERE active <> 1 AND first_name LIKE 'm%';




-- OR Operator
-- SELECT DISTINCT column1, column2,.......
-- FROM table_name
-- WHERE condition1 OR condition2 OR condition3 .......;
SELECT *
FROM customer
WHERE first_name LIKE 'm%' OR email LIKE 'n%' OR active = 0;

-- AND + OR operator
SELECT *
FROM address
WHERE district = 'QLD' AND (phone LIKE '6%' OR address_id > 4);





-- NOT Operator
-- SELECT DISTINCT column1, column2,.......
-- FROM table_name
-- WHERE NOT condition;
SELECT *
FROM customer
WHERE first_name NOT LIKE 'm%';

-- NOT BETWEEN
SELECT *
FROM customer 
WHERE customer_id NOT BETWEEN 10 AND 40;

-- NOT IN
SELECT *
FROM address
WHERE district NOT IN ('Texas', 'Hamilton');

-- NOT greater than
SELECT *
FROM customer
WHERE NOT customer_id > 50;

-- NOT less than
SELECT *
FROM customer
WHERE NOT customer_id < 50;





-- NULL VALUES
-- IS NULL Operator
SELECT *
FROM address
WHERE address2 IS NULL;

-- IS NOT NULL Operator
SELECT *
FROM address
WHERE address2 IS NOT NULL;





-- LIMIT clause
SELECT *
FROM customer
WHERE first_name LIKE 'n%'
ORDER BY customer_id DESC
LIMIT 3;






-- AGGREGATE function are often used with the GROUP BY clause.
-- MIN() -> smallest value
-- MAX() -> highest value
-- COUNT() -> number of rows
-- SUM() -> sum of values
-- AVG() -> average value



-- MIN() function
SELECT MIN(amount) AS min_amount
FROM payment;

SELECT MIN(amount) AS min_payment
FROM payment
GROUP BY customer_id;


-- MAX() function
SELECT MAX(amount)
FROM payment;

SELECT MAX(amount)
FROM payment
GROUP BY customer_id;


-- COUNT() function
SELECT COUNT(customer_id)
FROM customer;

SELECT COUNT(*)
FROM rental
GROUP BY customer_id;


-- SUM() function
SELECT SUM(amount)
FROM payment
WHERE customer_id = 2;

SELECT SUM(amount)
FROM payment
GROUP BY customer_id;


-- AVG() function
SELECT AVG(amount)
FROM payment;

SELECT AVG(amount)
FROM payment
GROUP BY customer_id;




-- LIKE function
SELECT *
FROM country 
WHERE country LIKE '%on%'; -- '%' means multiple of single character

SELECT *
FROM country
WHERE country LIKE 'a_g%'; -- '_' means one single character


SELECT *
FROM country 
WHERE country LIKE '[abc]%'; -- This does not work in mysql


SELECT *
FROM country
WHERE country REGEXP '^[abc]'; -- This returns countries with names starting either with a or b or c


SELECT *
FROM country
WHERE country LIKE '[a-f]%'; -- This also does not work in mysql


SELECT *
FROM country
WHERE country REGEXP '^[a-e]';






-- IN operator
SELECT *
FROM country
WHERE country IN ('Berlin', 'London', 'Egypt');

-- NOT IN operator
SELECT *
FROM customer
WHERE customer_id NOT IN (SELECT customer_id FROM rental);






-- BETWEEN Operator
SELECT *
FROM payment
WHERE amount BETWEEN 2 AND 5;

SELECT *
FROM country
WHERE country BETWEEN 'Algeria' AND 'Egypt' -- SELECTS EVERY Country alphabetically present between algeria and egypt
ORDER BY country;

SELECT *
FROM rental
WHERE rental_date BETWEEN '2005-05-25' AND '2005-05-27'; -- Returns rows from date 25 to 27


-- NOT BETWEEN Operator
SELECT *
FROM payment
WHERE amount NOT BETWEEN 2 AND 5;





-- Aliases -> means to set a temporary column name to get more idea about the query
SELECT customer_id AS "customer id" -- Gnerally double quotes need not be used but to use gap between words , this is needed
FROM customer;


-- Concatenate columns
SELECT address_id AS Customer, (address + ',' + district + ',' + city_id + ',' + postal_code) AS address -- This will not work in mySQL
FROM address;

SELECT address_id AS Customer, CONCAT(address ,',' , district ,',' , city_id ,',' , postal_code) AS address 
FROM address;






-- SQL Joins Clause
-- INNER JOIN -> Returns only rows that have matching value s in both tables
-- LEFT JOIN -> Returns all rows from the left table and only the matched rows from the right table
-- RIGHT JOIN -> Returns all rows from the right table and only the matched rows from the left table
-- FULL JOIN -> Return all rows when there is a match in either the left or the right



-- INNER JOIN Clause
-- SELECT column_name(One or more)
-- FROM table1 (Left Table)
-- INNER JOIN table2 (Right Table)
-- ON table1.column_name = table2.column_name;

SELECT c.first_name, c.last_name, ci.city
FROM customer c
INNER JOIN address a ON c.address_id = a.address_id
INNER JOIN city ci ON a.city_id = ci.city_id;

SELECT c.customer_id, CONCAT(c.first_name, "  " ,c.last_name)AS "Customer Name", COUNT(r.rental_id) AS total_rentals
FROM customer c
INNER JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id
ORDER BY total_rentals DESC;


SELECT f.title, COUNT(r.rental_id) AS total_rentals, SUM(p.amount) AS total_revenue
FROM film f
INNER JOIN inventory i ON f.film_id = i.film_id
INNER JOIN rental r ON i.inventory_id = r.inventory_id
INNER JOIN payment p ON r.rental_id = p.rental_id
GROUP BY f.film_id
ORDER BY total_revenue DESC;




-- LEFT JOIN Clause -> LEFT JOIN and LEFT OUTER JOIN are equal
-- SELECT column_name(One or more)
-- FROM table1 (Left Table)
-- LEFT JOIN table2 (Right Table)
-- ON table1.column_name = table2.column_name;

SELECT c.customer_id, r.rental_id
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id -- This will show customers who dont have rental id
ORDER BY c.customer_id;






-- RIGHT JOIN Clause 
-- SELECT column_name(One or more)
-- FROM table1 (Left Table)
-- RIGHT JOIN table2 (Right Table)
-- ON table1.column_name = table2.column_name;

SELECT f.film_id, CONCAT(a.first_name, " ", a.last_name) as Name
FROM film_actor f
RIGHT JOIN actor a ON f.actor_id = a.actor_id
ORDER BY Name;






-- FULL JOIN Clause 
-- SELECT column_name(One or more)
-- FROM table1 (Left Table)
-- FULL JOIN table2 (Right Table)
-- ON table1.column_name = table2.column_name
-- WHERE condition;

SELECT c.customer_id, COUNT(p.payment_id), SUM(p.amount) AS total_amount
FROM customer c
FULL JOIN payment p ON c.customer_id = p.customer_id -- This won't work in MYSQL
WHERE p.amount > 9
GROUP BY c.customer_id;

SELECT c.customer_id, COUNT(p.payment_id), SUM(p.amount) AS total_amount
FROM customer c
LEFT JOIN payment p ON c.customer_id = p.customer_id
WHERE p.amount > 9
GROUP BY c.customer_id
UNION
SELECT c.customer_id, COUNT(p.payment_id), SUM(p.amount) AS total_amount
FROM customer c
RIGHT JOIN payment p ON c.customer_id = p.customer_id
WHERE p.amount > 9
GROUP BY c.customer_id;





-- SELF JOIN -> Example by showing people who belong to the same city

SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS Person_1,
    CONCAT(c2.first_name, ' ', c2.last_name) AS Person_2,
    ci.city
FROM customer c
-- Connect the first person to their city
INNER JOIN address a  ON c.address_id = a.address_id
INNER JOIN city ci    ON a.city_id = ci.city_id
-- Connect the second person to their city
INNER JOIN address a2 ON ci.city_id = a2.city_id
INNER JOIN customer c2 ON a2.address_id = c2.address_id
-- The Magic Filter
WHERE c.customer_id < c2.customer_id;







-- HAVING Syntax -> This syntax is used with group by data clause
-- -> The where syntax is used before group by clause because the condition is imposed on all the rows
-- -> The having sytax is used after group by clause because the condition is imposed on aggregate rows

SELECT COUNT(rental_id) AS "Total rentals"
FROM rental
GROUP BY customer_id
HAVING COUNT(rental_id) > 30
ORDER BY COUNT(rental_id) DESC;



SELECT customer_id, COUNT(payment_id) AS number_of_payments, SUM(amount)
FROM payment
WHERE amount > 3
GROUP BY customer_id
HAVING COUNT(rental_id) > 10;






-- SELECT INTO -> used to create a new table and fill it with data from an existing table
-- SELECT * INTO newTable [IN external_db]
-- FROM sourceTable
-- WHERE condition;

SELECT * INTO customerBackup
FROM customer
WHERE store_id = 1; -- This does not work in mySQL

CREATE TABLE customerBackup AS
SELECT *
FROM customer
WHERE store_id = 1;

SELECT *
FROM customerBackup;

DROP TABLE customerBackup;






-- CASE Syntax -> Creates a new column of result based on different cases

SELECT title, description, rental_duration,
CASE
	WHEN rental_duration > 6 THEN 'High duration'
    WHEN rental_duration BETWEEN 4 AND 6 THEN 'Medium duration'
    ELSE 'Low duration'
END AS filmCategory -- This here will be new column name
FROM film;







-- COALESCE(), IFNULL() -> function is used to replace null values to 0

SELECT *, COALESCE(address2, 0)
FROM address;






/*
WHATEVER i write wont matter because this is a multiline
comment.
*/






-- CREATE DATABASE STATEMENT -> Used to create a new database
-- CREATE DATABASE datatbase_name

CREATE DATABASE testDB;
SHOW DATABASES;

-- DROP DATABASE testDB -> this will entirely delete testDB Database

USE testDB;


-- Populating the Database
CREATE TABLE testDB.customer LIKE sakila.customer;
INSERT INTO testDB.customer
SELECT *FROM sakila.customer;

SELECT *FROM customer;






-- BACKUP DATABASE Statement -> Should be used before deleting an entire database -> This is not the correct Syntax for MySQL
-- BACKUP DATABASE databasename -> the database that needs backup
-- TO DISK = 'FILEPATH' -> It is better to create the backup in a different disk





-- CREATE TABLE Statement -> used to create a new table in a database
 /*
 CREATE TABLE table_name(
	column1 dataType Constraint,
    .....
 )
 */
 
 CREATE TABLE persons(
	personId INT PRIMARY KEY,
    first_name VARCHAR(200),
    last_name VARCHAR(200),
    address VARCHAR(200)
);

-- DROP TABLE tableName -> Used to DELETE the entire table
-- TRUNCATE TABLE tableName -> Used to DELETE Only the values from a table

DROP TABLE persons;



-- ALTER TABLE Statement -> used to add, delete or modifiy columns in an existing table
/*
ALTER TABLE Operations:
	ADD column -> adds column
    DROP column -> deletes a column
    RENAME column -> renames a column
    MODIFIY column -> changes the data type, size, structure
    ADD CONSTRAINT -> adds a new constraint
    RENAME TABLE -> renames an entire table
*/

ALTER TABLE persons
ADD city VARCHAR(200);

ALTER TABLE persons
RENAME COLUMN address TO address_id;

ALTER TABLE persons
MODIFY address_id INT;







-- NOT NULL constraint -> specifies that a column can never have null values
-- UNIQUE constraint -> Specifies that a column has to always have distinct rows

CREATE TABLE address(
	addressId INT NOT NULL,
    address1 VARCHAR(200),
    address2 VARCHAR(200),
    postalCode INT,
    UNIQUE(addressId)
);


-- >  To add multiple unique or primary key constraints
CREATE TABLE address_new(
	addressId INT NOT NULL,
    address1 VARCHAR(200),
    address2 VARCHAR(200),
    postalCode INT,
    CONSTRAINT uc_address UNIQUE(addressId, PostalCode)
);

 CREATE TABLE persons(
	personId INT,
    first_name VARCHAR(200),
    last_name VARCHAR(200),
    address VARCHAR(200),
    PRIMARY KEY (personId)
);

CREATE TABLE address(
	addressId INT NOT NULL,
    address1 VARCHAR(200),
    address2 VARCHAR(200),
    postalCode INT,
    UNIQUE(addressId),
    CONSTRAINT pk_address PRIMARY KEY(addressId, postalCode)
);


DROP TABLE address;

-- > FOREIGN KEY constraint -> Establishes a link between two tables and prevent actions that might destroy the link
ALTER TABLE address_new
ADD CONSTRAINT fk_address_new PRIMARY KEY(addressId);

CREATE TABLE address(
	addressId INT NOT NULL,
    address1 VARCHAR(200),
    address2 VARCHAR(200),
    postalCode INT,
    UNIQUE(addressId),
    CONSTRAINT pk_address PRIMARY KEY(postalCode),
    CONSTRAINT fk_address FOREIGN KEY(addressId)
    REFERENCES address_new(addressId) 
);

ALTER TABLE address
DROP FOREIGN KEY fk_address; -- > this drops the foreign key






-- CHECK Constraint -> checks and adds modifies based on a condition
ALTER TABLE persons
ADD age INT;

ALTER TABLE persons
ADD CHECK (age >= 18);

ALTER TABLE persons
ADD CONSTRAINT chk_person CHECK (age >= 20 AND address = 'Germany');






-- DEFAULT constraint -> adds a default value unless now value is given to it
/*
CREATE TABLE Persons (
    ID int PRIMARY KEY,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255),
    Age int,
    City varchar(255) DEFAULT 'Sandnes'
);
*/

/*
ALTER TABLE Persons
ALTER City SET DEFAULT 'Sandnes';
*/





-- INDEX Constraint
/*
CREATE INDEX index_name
ON table_name (column1, column2, ...);

CREATE UNIQUE INDEX index_name
ON table_name (column1, column2, ...);
*/

/*
ALTER TABLE table_name
DROP INDEX index_name;
*/







-- AUTO INCREMENT -> adds new value in a auto way
/*
CREATE TABLE Persons (
    Personid int AUTO_INCREMENT PRIMARY KEY,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255),
    Age int
); --> It will start the increment from 1 by default


--> to start the increment from another number
ALTER TABLE Persons AUTO_INCREMENT = 100;
*/




-- Before modifying important columns in a table if the column is linked to another table via foreign key then we have to disable the foreign key first
/*
ALTER TABLE table_name
SET FOREIGN_KEY_CHECKS = 0;
Do the needed work
SET FOREIGN_KEY_CHECKS = 1;
*/





-- DATE TYPES
/*
DATE - format YYYY-MM-DD
DATETIME - format: YYYY-MM-DD HH:MI:SS
TIMESTAMP - format: YYYY-MM-DD HH:MI:SS
TIME - format: HH:MI:SS
YEAR - format YYYY or YY
*/

SELECT CURRENT_DATE();
SELECT CURRENT_TIME();
SELECT DATE('2026-03-13 07:30:45');
SELECT YEAR('2026-03-13 07:30:45');
SELECT TIME('2026-03-13 07:30:45');



 
 
 -- SQL Keywords
 /*
ADD -> Adds a column in an existing table
ADD CONSTRAINT -> Adds a constraint after a table is already created
ALL -> Returns true if all of the subquery values meet the condition
ALTER -> Adds, deletes, or modifies columns in a table, or changes the data type of a column in a table
ALTER COLUMN -> Changes the data type of a column in a table
ALTER TABLE -> Adds, deletes, or modifies columns in a table
ALTER VIEW -> Updates a view
AND -> Only includes rows where both conditions is true
ANY -> Returns true if any of the subquery values meet the condition
AS -> Renames a column or table with an alias
ASC	-> Sorts the result set in ascending order
BACKUP DATABASE -> Creates a back up of an existing database
BETWEEN	-> Selects values within a given range
CASE -> Creates different outputs based on conditions
CHECK -> A constraint that limits the value that can be placed in a column
COLUMN -> Changes the data type of a column or deletes a column in a table
CONSTRAINT -> Adds or deletes a constraint
CREATE -> Creates a database, index, view, table, or procedure
CREATE DATABASE -> Creates a new SQL database
CREATE INDEX -> Creates an index on a table (allows duplicate values)
CREATE OR REPLACE VIEW -> Updates a view
CREATE TABLE -> Creates a new table in the database
CREATE PROCEDURE -> Creates a stored procedure
CREATE UNIQUE INDEX -> Creates a unique index on a table (no duplicate values)
CREATE VIEW -> Creates a view based on the result set of a SELECT statement
DATABASE -> Creates or deletes an SQL database
DEFAULT -> A constraint that provides a default value for a column
DELETE -> Deletes rows from a table
DESC -> Sorts the result set in descending order
DISTINCT -> Selects only distinct (different) values
DROP -> Deletes a column, constraint, database, index, table, or view
DROP COLUMN -> Deletes a column in a table
DROP CONSTRAINT -> Deletes a UNIQUE, PRIMARY KEY, FOREIGN KEY, or CHECK constraint
DROP DATABASE -> Deletes an existing SQL database
DROP DEFAULT -> Deletes a DEFAULT constraint
DROP INDEX -> Deletes an index in a table
DROP TABLE -> Deletes an existing table in the database
DROP VIEW -> Deletes a view
EXEC -> Executes a stored procedure
EXISTS -> Tests for the existence of any record in a subquery
FOREIGN KEY -> A constraint that is a key used to link two tables together
FROM -> Specifies which table to select or delete data from
FULL OUTER JOIN -> Returns all rows when there is a match in either left table or right table
GROUP BY -> Groups the result set (used with aggregate functions: COUNT, MAX, MIN, SUM, AVG)
HAVING -> Used instead of WHERE with aggregate functions
IN -> Check if a specified column's value matches any value within a provided list
INDEX -> Creates or deletes an index in a table
INNER JOIN -> Returns rows that have matching values in both tables
INSERT INTO -> Inserts new rows in a table
INSERT INTO SELECT -> Copies data from one table into another table
IS NULL	-> Tests for empty values
IS NOT NULL -> Tests for non-empty values
JOIN -> Joins tables
LEFT JOIN -> Returns all rows from the left table, and the matching rows from the right table
LIKE -> Searches for a specified pattern in a column
LIMIT -> Specifies the number of records to return in the result set
NOT	-> Only includes rows where a condition is not true
NOT NULL -> A constraint that enforces a column to not accept NULL values
OR -> Includes rows where either condition is true
ORDER BY -> Sorts the result set in ascending or descending order
OUTER JOIN -> Returns all rows when there is a match in either left table or right table
PRIMARY KEY	-> A constraint that uniquely identifies each record in a database table
PROCEDURE -> A stored procedure
RIGHT JOIN -> Returns all rows from the right table, and the matching rows from the left table
ROWNUM -> Specifies the number of records to return in the result set
SELECT -> Selects data from a database
SELECT DISTINCT -> Selects only distinct (different) values
SELECT INTO -> Copies data from one table into a new table
SELECT TOP -> Specifies the number of records to return in the result set
SET	-> Specifies which columns and values that should be updated in a table
TABLE -> Creates a table, or adds, deletes, or modifies columns in a table, or deletes a table or data inside a table
TOP	-> Specifies the number of records to return in the result set
TRUNCATE TABLE -> Deletes the data inside a table, but not the table itself
UNION -> Combines the result set of two or more SELECT statements (only distinct values)
UNION ALL -> Combines the result set of two or more SELECT statements (allows duplicate values)
UNIQUE -> A constraint that ensures that all values in a column are unique
UPDATE -> Updates existing rows in a table
VALUES -> Specifies the values of an INSERT INTO statement
VIEW -> Creates, updates, or deletes a view
WHERE -> Filters a result set to include only records that fulfill a specified condition
 */
 
 
-- MYSQL functions
/*
ASCII -> Returns the ASCII value for the specific character
CHAR_LENGTH -> Returns the length of a string (in characters)
CHARACTER_LENGTH -> Returns the length of a string (in characters)
CONCAT -> Adds two or more expressions together
CONCAT_WS -> Adds two or more expressions together with a separator
FIELD -> Returns the index position of a value in a list of values
FIND_IN_SET -> Returns the position of a string within a list of strings
FORMAT -> Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal places
INSERT -> Inserts a string within a string at the specified position and for a certain number of characters
INSTR -> Returns the position of the first occurrence of a string in another string
LCASE -> Converts a string to lower-case
LEFT -> Extracts a number of characters from a string (starting from left)
LENGTH -> Returns the length of a string (in bytes)
LOCATE -> Returns the position of the first occurrence of a substring in a string
LOWER -> Converts a string to lower-case
LPAD -> Left-pads a string with another string, to a certain length
LTRIM -> Removes leading spaces from a string
MID -> Extracts a substring from a string (starting at any position)
POSITION -> Returns the position of the first occurrence of a substring in a string
REPEAT -> Repeats a string as many times as specified
REPLACE -> Replaces all occurrences of a substring within a string, with a new substring
REVERSE -> Reverses a string and returns the result
RIGHT -> Extracts a number of characters from a string (starting from right)
RPAD -> Right-pads a string with another string, to a certain length
RTRIM -> Removes trailing spaces from a string
SPACE -> Returns a string of the specified number of space characters
STRCMP -> Compares two strings
SUBSTR -> Extracts a substring from a string (starting at any position)
SUBSTRING -> Extracts a substring from a string (starting at any position)
SUBSTRING_INDEX -> Returns a substring of a string before a specified number of delimiter occurs
TRIM -> Removes leading and trailing spaces from a string
UCASE -> Converts a string to upper-case
UPPER -> Converts a string to upper-case
*/

/*
ABS -> Returns the absolute value of a number
ACOS -> Returns the arc cosine of a number
ASIN -> Returns the arc sine of a number
ATAN -> Returns the arc tangent of one or two numbers
ATAN2 -> Returns the arc tangent of two numbers
AVG -> Returns the average value of an expression
CEIL -> Returns the smallest integer value that is >= to a number
CEILING -> Returns the smallest integer value that is >= to a number
COS -> Returns the cosine of a number
COT -> Returns the cotangent of a number
COUNT -> Returns the number of records returned by a select query
DEGREES -> Converts a value in radians to degrees
DIV -> Used for integer division
EXP -> Returns e raised to the power of a specified number
FLOOR -> Returns the largest integer value that is <= to a number
GREATEST -> Returns the greatest value of the list of arguments
LEAST -> Returns the smallest value of the list of arguments
LN -> Returns the natural logarithm of a number
LOG -> Returns the natural logarithm of a number, or the logarithm of a number to a specified base
LOG10 -> Returns the natural logarithm of a number to base 10
LOG2 -> Returns the natural logarithm of a number to base 2
MAX -> Returns the maximum value in a set of values
MIN -> Returns the minimum value in a set of values
MOD -> Returns the remainder of a number divided by another number
PI -> Returns the value of PI
POW -> Returns the value of a number raised to the power of another number
POWER -> Returns the value of a number raised to the power of another number
RADIANS -> Converts a degree value into radians
RAND -> Returns a random number
ROUND -> Rounds a number to a specified number of decimal places
SIGN -> Returns the sign of a number
SIN -> Returns the sine of a number
SQRT -> Returns the square root of a number
SUM -> Calculates the sum of a set of values
TAN -> Returns the tangent of a number
TRUNCATE -> Truncates a number to the specified number of decimal places
*/

/*
ADDDATE -> Adds a time/date interval to a date and then returns the date
ADDTIME -> Adds a time interval to a time/datetime and then returns the time/datetime
CURDATE -> Returns the current date
CURRENT_DATE -> Returns the current date
CURRENT_TIME -> Returns the current time
CURRENT_TIMESTAMP -> Returns the current date and time
CURTIME -> Returns the current time
DATE -> Extracts the date part from a datetime expression
DATEDIFF -> Returns the number of days between two date values
DATE_ADD -> Adds a time/date interval to a date and then returns the date
DATE_FORMAT -> Formats a date
DATE_SUB -> Subtracts a time/date interval from a date and then returns the date
DAY -> Returns the day of the month for a given date
DAYNAME -> Returns the weekday name for a given date
DAYOFMONTH -> Returns the day of the month for a given date
DAYOFWEEK -> Returns the weekday index for a given date
DAYOFYEAR -> Returns the day of the year for a given date
EXTRACT -> Extracts a part from a given date
FROM_DAYS -> Returns a date from a numeric datevalue
HOUR -> Returns the hour part for a given date
LAST_DAY -> Extracts the last day of the month for a given date
LOCALTIME -> Returns the current date and time
LOCALTIMESTAMP -> Returns the current date and time
MAKEDATE -> Creates and returns a date based on a year and a number of days value
MAKETIME -> Creates and returns a time based on an hour, minute, and second value
MICROSECOND -> Returns the microsecond part of a time/datetime
MINUTE -> Returns the minute part of a time/datetime
MONTH -> Returns the month part for a given date
MONTHNAME -> Returns the name of the month for a given date
NOW -> Returns the current date and time
PERIOD_ADD -> Adds a specified number of months to a period
PERIOD_DIFF -> Returns the difference between two periods
QUARTER -> Returns the quarter of the year for a given date value
SECOND -> Returns the seconds part of a time/datetime
SEC_TO_TIME -> Returns a time value based on the specified seconds
STR_TO_DATE -> Returns a date based on a string and a format
SUBDATE -> Subtracts a time/date interval from a date and then returns the date
SUBTIME -> Subtracts a time interval from a datetime and then returns the time/datetime
SYSDATE -> Returns the current date and time
TIME -> Extracts the time part from a given time/datetime
TIME_FORMAT -> Formats a time by a specified format
TIME_TO_SEC -> Converts a time value into seconds
TIMEDIFF -> Returns the difference between two time/datetime expressions
TIMESTAMP -> Returns a datetime value based on a date or datetime value
TO_DAYS -> Returns the number of days between a date and date "0000-00-00"
WEEK -> Returns the week number for a given date
WEEKDAY -> Returns the weekday number for a given date
WEEKOFYEAR -> Returns the week number for a given date
YEAR -> Returns the year part for a given date
YEARWEEK -> Returns the year and week number for a given date
*/

/*
BIN -> Returns a binary representation of a number
BINARY -> Converts a value to a binary string
CASE -> Goes through conditions and return a value when the first condition is met
CAST -> Converts a value (of any type) into a specified datatype
COALESCE -> Returns the first non-null value in a list
CONNECTION_ID -> Returns the unique connection ID for the current connection
CONV -> Converts a number from one numeric base system to another
CONVERT -> Converts a value into the specified datatype or character set
CURRENT_USER -> Returns the user name and host name for the MySQL account that the server used to authenticate the current client
DATABASE -> Returns the name of the current database
IF -> Returns a value if a condition is TRUE, or another value if a condition is FALSE
IFNULL -> Return a specified value if the expression is NULL, otherwise return the expression
ISNULL -> Returns 1 or 0 depending on whether an expression is NULL
LAST_INSERT_ID -> Returns the AUTO_INCREMENT id of the last row that has been inserted in a table
NULLIF -> Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is returned
SESSION_USER -> Returns the current MySQL user name and host name
SYSTEM_USER -> Returns the current MySQL user name and host name
USER -> Returns the current MySQL user name and host name
VERSION -> Returns the current version of the MySQL database
*/