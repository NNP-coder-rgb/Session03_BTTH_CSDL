

CREATE TABLE PRODUCT(
    pro_id CHAR(5) PRIMARY KEY,
    pro_name VARCHAR(100) NOT NULL,
    pro_size CHAR(5) CHECK(pro_size IN('S', 'M','L', 'XL','XXL')),
    pro_price DECIMAL(10,2) CHECK(pro_price  >0)
)

INSERT INTO PRODUCT(pro_id, pro_name, pro_size, pro_price)
VALUES ('P01', 'Ao so mi trang', 'L',250000),
    ('P02', 'Quan jean xanh', 'M',450000),
    ('P03', 'Ao thun Basic', 'XL',150000);

UPDATE PRODUCT 
SET pro_price = 400000
WHERE pro_id = 'P02';

UPDATE product
SET pro_price = pro_price * 1.1;

DELETE FROM PRODUCT 
WHERE pro_id = 'P03';

SELECT * FROM PRODUCT;

SELECT pro_name, pro_size
FROM product;

SELECT * FROM product
WHERE pro_price > 300000;