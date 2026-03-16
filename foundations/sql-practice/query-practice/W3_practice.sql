DESC publisher;

ALTER TABLE publisher 
ADD (
    ext1 NUMBER(3),
    ext2 NUMBER(3)
);

ALTER TABLE publisher 
DROP COLUMN ext1;

ALTER TABLE publisher 
DROP COLUMN ext2;

ALTER TABLE books 
MODIFY retail NUMBER(6, 2);

DESC books;

SELECT MAX(LENGTH(TITLE)) 
FROM books;

ALTER TABLE books 
MODIFY title VARCHAR2(35); -- we can alter back to VARCHAR2(30); decreasing the size can contain the data

ALTER TABLE books 
MODIFY discount DEFAULT 0;

SELECT column_name, data_default 
FROM user_tab_cols 
WHERE table_name = 'BOOKS';

SELECT * 
FROM books;

SELECT column_name, hidden_column 
FROM user_tab_cols 
WHERE table_name = 'TEST_INVIS';

ALTER TABLE test_invis 
MODIFY col2 VISIBLE;

ALTER TABLE orderitems 
MODIFY paideach VISIBLE;

SELECT order#, paideach 
FROM orderitems;

ALTER TABLE orders 
SET UNUSED (shipstreet, shipcity, shipstate);

SELECT column_name, hidden_column 
FROM user_tab_cols 
WHERE table_name = 'ORDERS';

SELECT shipstreet, shicity, shipstate 
FROM orders; -- invalid

SELECT order#, shipzip 
FROM orders;

ALTER TABLE orders 
MODIFY shipzip INVISIBLE;

ALTER TABLE orders 
DROP UNUSED COLUMNs;

DESC cust_mkt; -- if not exist, create a new one copy from TABLE customers, then rename it

CREATE TABLE cust_mkt_2026 
AS (
    SELECT *
    FROM customers 
);

RENAME cust_mkt TO cust_mkt_2026;

DESC cust_mkt_2026;

TRUNCATE TABLE cust_mkt_2026; -- all rows are delected, but table structure still exists

-- we cannot redo DDL, but can redo DML
-- cannot get data back if using TRUNCATE, can get data back if using DELETE

DROP TABLE cust_mkt_2026 PURGE;

-- what if dropped the wrong table?

SELECT original_name, object_name, operation, type 
FROM recyclebin;

FLASHBACK TABLE cust_mkt_2026 
TO BEFORE DROP;

PURGE TABLE cust_mkt_2026;

PURGE recyclebin;

CREATE TABLE test1
(column1 NUMBER(3) CONSTRAINT  test1_column1_pk  PRIMARY KEY, 
column2 VARCHAR2(12) NOT NULL,
column3 NUMBER(5,2));

SELECT *
FROM user_constraints 
WHERE table_name = 'TEST1';

CREATE TABLE test2
(column1 NUMBER(3),
column2 VARCHAR2(12) NOT NULL,
column3 NUMBER(5),
column4 VARCHAR2(6),
CONSTRAINT test2_column1_pk PRIMARY KEY (column1), 
CONSTRAINT test2_column3_4_uk UNIQUE (column3, column4)
);

CREATE TABLE test3
(column1 NUMBER(3),
column2 NUMBER(4),
column3 VARCHAR2(12) NOT NULL,
column4 VARCHAR2(6),
CONSTRAINT test3_column1_2_pk PRIMARY KEY (column1, column2), 
CONSTRAINT test3_column4_uk UNIQUE (column4)
);
-- Column-level approach & Table-level approach function the same, depends on your preferences
-- you cannot create composite_primary_key using column_level approach

SELECT *
FROM user_constraints 
WHERE table_name = 'TEST3';

DESC acctmanager;

ALTER TABLE acctmanager 
ADD CONSTRAINT acctmanager_amid_pk PRIMARY KEY (amid);

SELECT *
FROM user_constraints 
WHERE table_name = 'ACCTMANAGER';

CREATE TABLE customers1 
AS (
    SELECT * 
    FROM customers 
);

SELECT constraint_name, constraint_type, search_condition 
FROM user_constraints 
WHERE table_name='CUSTOMERS';

SELECT constraint_name, constraint_type, search_condition 
FROM user_constraints 
WHERE table_name='CUSTOMERS1';

ALTER TABLE customers1 
ADD CONSTRAINT customers1_customer#_pk PRIMARY KEY (customer#);

SELECT * 
FROM customers1;

INSERT INTO customers1 (customer#, lastname, firstname) 
VALUES (1020, 'MALFOY', 'DRACO');

SELECT * 
FROM user_constraints 
WHERE table_name = 'ORDERITEMS';

CREATE TABLE orderitems1 
AS (
    SELECT * 
    FROM orderitems 
);

ALTER TABLE orderitems1 
ADD CONSTRAINT orderitems1_order#_item#_pk PRIMARY KEY (order#, item#);

SELECT * 
FROM user_cons_columns 
WHERE table_name = 'ORDERITEMS1';

ALTER TABLE orderitems1 
ADD (
    CONSTRAINT orderitems1_order#_fk FOREIGN KEY (order#) 
    REFERENCES orders (order#),
    CONSTRAINT orderitems1_sbn_fk FOREIGN KEY (isbn) 
    REFERENCES books (isbn)
);

SELECT * 
FROM user_constraints 
WHERE table_name = 'ORDERITEMS1';

ALTER TABLE bookauthor 
ADD 
CONSTRAINT bookauthor_authorid_fk FOREIGN KEY (authorid) 
REFERENCES author (authorid) ON DELETE CASCADE;