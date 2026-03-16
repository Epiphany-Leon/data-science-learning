DESC books;
DESC customers;

SELECT table_name
FROM user_tables;

SELECT *
FROM user_tables;

SELECT *
FROM books;

-- This is a comment line
/* comment start here
   comment continues
   comment ends here */

SELECT isbn, title, cost, category
FROM books;

SELECT title AS "Book Title" -- "Title!" is okay; remember to have double quotations; AS is optional
FROM books;

SELECT isbn, title, retail, cost, retail - cost Profit
FROM books;

DESC books;

SELECT isbn, title, retail, discount, retail - discount "Sales Price"
FROM books;

DESC customers;

SELECT DISTINCT state
FROM customers;

SELECT firstname, lastname
FROM customers;

SELECT firstname || ' ' || lastname || ' is the best!!!' "Customer Name"
FROM customers;

CREATE TABLE acctmanager
(
    amid CHAR(4),
    amfirst VARCHAR2(12),
    amlast VARCHAR2(12),
    amedate DATE DEFAULT SYSDATE,
    amsal NUMBER(8, 2),
    amcomm NUMBER(7,2) DEFAULT 0,
    amearn AS (amsal+amcomm), -- virtual column; we need "AS" here
    region CHAR(2)
);

DESC acctmanager;

SELECT table_name 
FROM user_tables;

SELECT * 
FROM acctmanager;

SELECT column_name, data_type, data_default 
FROM user_tab_columns
WHERE table_name = 'ACCTMANAGER'; -- search condition; exact match

-- always use single quote in SQL encountering string literals
-- only column alias can use double quote

CREATE TABLE test_invis 
(
    col1 CHAR(1),
    col2 NUMBER(4) invisible
);

CREATE TABLE test_invis1 
(
    col1 CHAR(1),
    col2 NUMBER(4) invisible
);

DESC test_invis;
DESC test_invis1;

SELECT * 
FROM test_invis;

SELECT column_name, hidden_column, data_type 
FROM user_tab_cols 
WHERE table_name = 'TEST_INVIS';

SELECT column_name, table_name 
FROM user_tab_cols 
WHERE hidden_column = 'YES';

CREATE TABLE cust_mkt 
AS (
    SELECT customer#, city, state, zip, referred, region 
    FROM customers
    );

DESC cust_mkt;

SELECT * 
FROM cust_mkt;

CREATE TABLE cust_mkt1 (customer_id, city, state, zip, referred, region)
AS (
    SELECT customer#, city, state, zip, referred, region 
    FROM customers
    );

SELECT * 
FROM cust_mkt1;
