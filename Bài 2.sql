-- ở trong bảng thiếu ràng buộc không được để trống ở phần tên và email, điều kiện check ở thuộc tính tuổi,nên khi nhập thông tin người dùng có thể để trống các thông tin đó => có thể sẽ có thông tin rác
use baitap;
CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY,
FullName VARCHAR(100),
Email NVARCHAR(100),
Age INT
);
alter table CUSTOMERS
modify column FullName varchar(100) not null;
alter table CUSTOMERS
modify column Email varchar(100) not null;
alter table CUSTOMERS
modify column Age int check(Age > 0)