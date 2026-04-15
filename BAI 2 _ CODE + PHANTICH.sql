CREATE DATABASE customer_manag;
USE customer_manag;

CREATE TABLE CUSTOMERS(
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),  
    AGE INT
);

-- ở đây thiếu mất cái rằng buộc constraint cho thuộc tính email của customer , và tính cả fullname
-- chính vì thế nó sẽ bị coi như một khách ảo , còn về phần độ tuổi của khách hàng 
-- thì thiếu mất một rằng buộc để check số tuổi lớn hơn 0 , 
-- để sửa ta sẽ dùng ALTER 

ALTER TABLE CUSTOMERS
MODIFY COLUMN FullName VARCHAR(100) NOT NULL;


ALTER TABLE CUSTOMERS
MODIFY COLUMN Email VARCHAR(100) NOT NULL;

ALTER TABLE CUSTOMERS
MODIFY COLUMN AGE INT CHECK(AGE > 0);

SELECT * FROM CUSTOMERS
