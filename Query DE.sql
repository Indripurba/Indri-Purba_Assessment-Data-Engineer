--Stores information about retail branches
create table branch_details (
branch_code VARCHAR (10) primary key,
branch_name VARCHAR (100),
region_id INT,
operation_start_date DATE, 
is_active BOOLEAN,
max_capacity INT,
last_renovation_date DATE
);

INSERT INTO branch_details VALUES
('B001', 'Jakarta Selatan', 01, '2020-01-01', true, 500, '2022-06-01'),
('B002', 'Jakarta Barat', 02, '2019-03-15', true, 450, '2021-12-10'),
('B003', 'Bandung Kota', 03, '2021-05-10', true, 400, '2023-01-20'),
('B004', 'Surabaya Timur', 04, '2018-07-01', true, 600, '2020-11-11'),
('B005', 'Medan Kota', 05 , '2022-02-01', true, 350, '2023-06-05'),
('B006', 'Semarang', 06, '2020-10-10', false, 300, '2021-09-09'),
('B007', 'Makassar', 07, '2019-08-08', true, 420, '2022-12-12'),
('B008', 'Denpasar', 08, '2021-04-04', true, 380, '2023-03-03'),
('B009', 'Yogyakarta', 09, '2018-12-12', true, 410, '2020-10-10'),
('B010', 'Palembang', 10, '2022-06-06', true, 360, '2023-05-05'),
('B011', 'Bekasi', 11, '2021-01-15', true, 480, '2023-02-02'),
('B012', 'Depok', 12, '2020-03-20', true, 460, '2022-08-18'),
('B013', 'Bogor', 13, '2019-11-11', true, 430, '2021-10-10'),
('B014', 'Malang', 14, '2018-05-05', true, 520, '2020-07-07'),
('B015', 'Sidoarjo', 15 , '2021-09-09', true, 390, '2023-04-04'),
('B016', 'Padang', 16, '2020-12-12', true, 340, '2022-11-11'),
('B017', 'Pekanbaru', 17, '2019-06-06', true, 370, '2021-06-16'),
('B018', 'Banjarmasin', 19, '2021-07-07', true, 360, '2023-01-01'),
('B019', 'Pontianak', 20, '2020-02-02', false, 310, '2022-05-05'),
('B020', 'Manado', 21, '2019-04-04', true, 330, '2021-09-19');

-- Staff information across branches 
CREATE TABLE staff_records ( 
    staff_id VARCHAR(15) PRIMARY KEY, 
    branch_code VARCHAR(10), 
    join_date DATE, 
    role_code VARCHAR(5), 
    base_salary DECIMAL(12,2), 
    supervisor_id VARCHAR(15), 
    resignation_date DATE, 
    performance_score DECIMAL(3,2), 
    FOREIGN KEY (branch_code) REFERENCES branch_details(branch_code) 
); 

insert into staff_records VALUES
('S001', 'B002', '2019-03-15', 'R0054', '12000000',NULL, '2019-03-15', '4.5'),
('S002','B001','2020-01-10','R002',10000000,'SP1',NULL,4.2),
('S003','B003','2018-07-22','R003',9500000,'SP2',NULL,4.0),
('S004','B002','2021-05-03','R001',11000000,'SP1',NULL,4.6),
('S005','B004','2019-11-11','R004',13000000,'SP3',NULL,4.8),
('S006','B001','2022-02-01','R002',9000000,'SP2',NULL,3.9),
('S007','B003','2020-09-17','R003',9800000,'SP2',NULL,4.1),
('S008','B004','2017-06-30','R005',15000000,'SP3',NULL,4.9),
('S009','B002','2018-12-05','R004',12500000,'SP1',NULL,4.4),
('S010','B001','2019-08-19','R001',10500000,'SP1',NULL,4.3),
('S011','B003','2021-01-14','R002',9700000,'SP2',NULL,4.0),
('S012','B004','2016-04-25','R005',16000000,'SP3',NULL,5.0),
('S013','B002','2020-10-09','R003',9900000,'SP1',NULL,4.2),
('S014','B001','2018-03-12','R004',11500000,'SP2',NULL,4.1),
('S015','B003','2019-06-18','R001',10800000,'SP2',NULL,4.3),
('S016','B004','2022-07-01','R002',9200000,'SP3',NULL,3.8),
('S017','B002','2017-09-27','R005',15500000,'SP1',NULL,4.7),
('S018','B001','2016-11-08','R004',11800000,'SP2',NULL,4.4),
('S019','B003','2020-05-21','R003',10200000,'SP2',NULL,4.2),
('S020','B004','2018-02-16','R001',11000000,'SP3',NULL,4.5);

-- Product catalog with hierarchical categories 
CREATE TABLE product_hierarchy ( 
    product_code VARCHAR(20) PRIMARY KEY, 
    product_name VARCHAR(100), 
    category_l1 VARCHAR(50),  -- Main category 
    category_l2 VARCHAR(50),  -- Sub-category 
    category_l3 VARCHAR(50),  -- Detailed category 
    unit_cost DECIMAL(12,2), 
    unit_price DECIMAL(12,2), 
    supplier_id VARCHAR(10), 
    minimum_stock INT, 
    is_perishable BOOLEAN);

INSERT INTO product_hierarchy (
    product_code,
    product_name,
    category_l1,
    category_l2,
    category_l3,
    unit_cost,
    unit_price,
    supplier_id,
    minimum_stock,
    is_perishable
) VALUES
('P001', 'Beras Premium 5kg', 'Grocery', 'Staple Food', 'Rice', 55000, 65000, 'SUP01', 50, false),
('P002', 'Gula Pasir 1kg', 'Grocery', 'Staple Food', 'Sugar', 12000, 15000, 'SUP01', 60, false),
('P003', 'Minyak Goreng 1L', 'Grocery', 'Cooking Oil', 'Palm Oil', 18000, 22000, 'SUP02', 40, false),
('P004', 'Susu UHT 1L', 'Dairy', 'Milk', 'UHT Milk', 14000, 18000, 'SUP03', 30, true),
('P005', 'Keju Cheddar 200g', 'Dairy', 'Cheese', 'Cheddar', 25000, 32000, 'SUP03', 25, true),
('P006', 'Telur Ayam 1kg', 'Protein', 'Eggs', 'Chicken Egg', 23000, 28000, 'SUP04', 40, true),
('P007', 'Daging Ayam 1kg', 'Protein', 'Meat', 'Chicken', 32000, 38000, 'SUP04', 20, true),
('P008', 'Daging Sapi 1kg', 'Protein', 'Meat', 'Beef', 90000, 110000, 'SUP05', 15, true),
('P009', 'Mie Instan', 'Grocery', 'Instant Food', 'Noodles', 2500, 3500, 'SUP06', 100, false),
('P010', 'Air Mineral 600ml', 'Beverage', 'Water', 'Mineral Water', 2500, 4000, 'SUP06', 120, false),
('P011', 'Kopi Bubuk 200g', 'Beverage', 'Coffee', 'Ground Coffee', 18000, 25000, 'SUP07', 35, false),
('P012', 'Teh Celup 25pcs', 'Beverage', 'Tea', 'Tea Bag', 8000, 12000, 'SUP07', 50, false),
('P013', 'Roti Tawar', 'Bakery', 'Bread', 'White Bread', 9000, 14000, 'SUP08', 25, true),
('P014', 'Biskuit Coklat', 'Snack', 'Biscuits', 'Chocolate Biscuit', 7000, 11000, 'SUP09', 45, false),
('P015', 'Coklat Batang', 'Snack', 'Chocolate', 'Milk Chocolate', 10000, 15000, 'SUP09', 40, false),
('P016', 'Sabun Mandi', 'Personal Care', 'Body Care', 'Soap', 5000, 9000, 'SUP10', 60, false),
('P017', 'Shampoo 170ml', 'Personal Care', 'Hair Care', 'Shampoo', 12000, 18000, 'SUP10', 50, false),
('P018', 'Pasta Gigi', 'Personal Care', 'Oral Care', 'Toothpaste', 7000, 12000, 'SUP10', 55, false),
('P019', 'Detergen Bubuk 1kg', 'Household', 'Cleaning', 'Laundry Detergent', 18000, 26000, 'SUP11', 30, false),
('P020', 'Pembersih Lantai', 'Household', 'Cleaning', 'Floor Cleaner', 14000, 20000, 'SUP11', 30, false);

-- Daily inventory movements 
CREATE TABLE inventory_movements ( 
    movement_id BIGINT PRIMARY KEY, 
    product_code VARCHAR(20),
    branch_code VARCHAR(10), 
    transaction_type CHAR(3),  -- IN, OUT, ADJ (adjustment), RTN (return), EXP (expired) 
    quantity INT, 
    transaction_date DATE, 
    batch_number VARCHAR(20), 
    expiry_date DATE, 
    unit_cost_at_time DECIMAL(12,2), 
    FOREIGN KEY (product_code) REFERENCES product_hierarchy(product_code), 
    FOREIGN KEY (branch_code) REFERENCES branch_details(branch_code) 
);

INSERT INTO inventory_movements (
    movement_id,
    product_code,
    branch_code,
    transaction_type,
    quantity,
    transaction_date,
    batch_number,
    expiry_date,
    unit_cost_at_time
) VALUES
(1001, 'P001', 'B001', 'IN', 100, '2023-10-01', 'BAT001', '2026-10-20', 55000),
(1002, 'P001', 'B001', 'OUT', 40, '2023-10-05', 'BAT001', '2026-10-20', 55000),
(1003, 'P002', 'B001', 'IN', 80, '2023-10-02', 'BAT002', '2026-10-20', 12000),
(1004, 'P002', 'B001', 'OUT', 30, '2023-10-06', 'BAT002', '2024-10-20', 12000),
(1005, 'P004', 'B002', 'IN', 50, '2023-10-03', 'BAT003', '2025-12-01', 14000),
(1006, 'P004', 'B002', 'OUT', 20, '2023-10-07', 'BAT003', '2025-12-01', 14000),
(1007, 'P004', 'B002', 'EXP', 5,  '2023-12-02', 'BAT003', '2026-12-01', 14000),
(1008, 'P006', 'B003', 'IN', 60, '2023-10-04', 'BAT004', '2026-11-15', 23000),
(1009, 'P006', 'B003', 'OUT', 25, '2023-10-08', 'BAT004', '2026-11-15', 23000),
(1010,'P006', 'B003', 'EXP', 3,  '2023-11-16', 'BAT004', '2026-11-15', 23000),
(1011,'P009', 'B004', 'IN', 200,'2023-10-01', 'BAT005', '2025-10-20' , 2500),
(1012,'P009', 'B004', 'OUT', 90, '2023-10-05', 'BAT005', '2026-10-20', 2500),
(1013,'P010', 'B004', 'IN', 150,'2023-10-02', 'BAT006', '2027-10-20', 2500),
(1014,'P010', 'B004', 'OUT', 70, '2023-10-06', 'BAT006', '2024-10-20', 2500),
(1015,'P007', 'B005', 'IN', 40, '2023-10-03', 'BAT007', '2024-10-20', 32000),
(1016,'P007', 'B005', 'OUT', 15, '2023-10-07', 'BAT007', '2026-10-20', 32000),
(1017,'P007', 'B005', 'EXP', 4,  '2023-10-21', 'BAT007', '2024-10-20', 32000),
(1018,'P003', 'B002', 'IN', 70, '2023-10-04', 'BAT008', '2025-10-20', 18000),
(1019,'P003', 'B002', 'OUT', 35, '2023-10-09', 'BAT008', '2027-10-20', 18000),
(1020,'P005', 'B003', 'IN', 30, '2023-10-05', 'BAT009', '2027-11-30', 25000);



-- Sales transactions 
CREATE TABLE sales_transactions ( 
    transaction_id VARCHAR(30) PRIMARY KEY, 
    branch_code VARCHAR(10), 
    transaction_date TIMESTAMP, 
    staff_id VARCHAR(15), 
    payment_method VARCHAR(10), 
    total_amount DECIMAL(12,2), 
    discount_amount DECIMAL(12,2), 
    loyalty_points_earned INT, 
    loyalty_points_redeemed INT, 
    customer_id VARCHAR(20), 
    FOREIGN KEY (branch_code) REFERENCES branch_details(branch_code), 
    FOREIGN KEY (staff_id) REFERENCES staff_records(staff_id) 
);
INSERT INTO sales_transactions (
    transaction_id,
    branch_code,
    transaction_date,
    staff_id,
    payment_method,
    total_amount,
    discount_amount,
    loyalty_points_earned,
    loyalty_points_redeemed,
    customer_id
) VALUES
('T001', 'B001', '2023-10-01 10:15:00', 'S001', 'CASH', 150000, 10000, 15, 6, 'C001'),
('T002', 'B001', '2023-10-01 11:30:00', 'S001', 'QRIS',  85000,  5000,  8,  8, 'C002'),
('T003', 'B001', '2023-10-02 09:45:00', 'S002', 'DEBIT', 120000, 0,     12, 12, 'C003'),
('T004', 'B002', '2023-10-02 14:20:00', 'S002', 'CASH',  95000,  5000,  9,  3, 'C004'),
('T005', 'B002', '2023-10-03 10:05:00', 'S003', 'QRIS',  200000, 15000, 20, 7, 'C005'),
('T006', 'B002', '2023-10-03 16:40:00', 'S003', 'DEBIT', 175000, 10000, 17, 12, 'C006'),
('T007', 'B003', '2023-10-04 11:10:00', 'S004', 'CASH',  90000,  0,     9,  5, 'C007'),
('T008', 'B003', '2023-10-04 13:55:00', 'S004', 'QRIS',  140000, 5000, 14, 0, 'C008'),
('T009', 'B003', '2023-10-05 09:30:00', 'S005', 'DEBIT', 220000, 20000, 22, 12, 'C009'),
('T010','B004', '2023-10-05 15:45:00', 'S005', 'CASH',  110000, 0,     11, 2, 'C010'),
('T011','B004', '2023-10-06 10:25:00', 'S001', 'QRIS',  180000, 10000, 18, 8, 'C011'),
('T012','B004', '2023-10-06 17:10:00', 'S001', 'DEBIT', 160000, 0,     16, 10, 'C012'),
('T013','B005', '2023-10-07 09:50:00', 'S002', 'CASH',  130000, 5000, 13, 1, 'C013'),
('T014','B005', '2023-10-07 12:35:00', 'S002', 'QRIS',  195000, 15000, 19, 2, 'C014'),
('T015','B005', '2023-10-08 10:10:00', 'S003', 'DEBIT', 210000, 20000, 21, 2, 'C015'),
('T016','B001', '2023-10-08 14:45:00', 'S003', 'CASH',  88000,  0,     8,  2, 'C016'),
('T017','B002', '2023-10-09 11:20:00', 'S004', 'QRIS',  165000, 10000, 16, 4, 'C017'),
('T018','B003', '2023-10-09 16:30:00', 'S004', 'DEBIT', 145000, 5000, 14, 5, 'C018'),
('T019','B004', '2023-10-10 10:40:00', 'S005', 'CASH',  175000, 10000, 17, 5, 'C019'),
('T020','B005', '2023-10-10 15:55:00', 'S005', 'QRIS',  225000, 20000, 22, 5, 'C020');


-- Sales transaction details 
CREATE TABLE sales_line_items ( 
    transaction_id VARCHAR(30), 
    line_number INT, 
    product_code VARCHAR(20), 
    quantity INT, 
    unit_price_at_time DECIMAL(12,2), 
    discount_percentage DECIMAL(5,2), 
    total_line_amount DECIMAL(12,2), 
    PRIMARY KEY (transaction_id, line_number), 
    FOREIGN KEY (transaction_id) REFERENCES sales_transactions(transaction_id), 
    FOREIGN KEY (product_code) REFERENCES product_hierarchy(product_code) 
); 
INSERT INTO sales_line_items (
    transaction_id,
    line_number,
    product_code,
    quantity,
    unit_price_at_time,
    discount_percentage,
    total_line_amount
) VALUES
('T001', 1, 'P001', 2, 50000, 0, 100000),
('T001', 2, 'P002', 1, 75000, 10, 67500),
('T002', 1, 'P003', 3, 30000, 0, 90000),
('T002', 2, 'P001', 1, 50000, 5, 47500),
('T003', 1, 'P004', 5, 20000, 5, 100000),
('T004', 1, 'P002', 2, 75000, 15, 127500),
('T004', 2, 'P005', 1, 120000, 0, 120000),
('T005', 1, 'P003', 4, 30000, 10, 108000),
('T006', 1, 'P006', 2, 90000, 0, 180000),
('T006', 2, 'P001', 1, 50000, 0, 50000),
('T007', 1, 'P007', 3, 40000, 5, 114000),
('T008', 1, 'P002', 1, 75000, 0, 75000),
('T008', 2, 'P003', 2, 30000, 0, 60000),
('T009', 1, 'P004', 6, 20000, 10, 108000),
('T010', 1, 'P005', 2, 120000, 20, 192000),
('T011', 1, 'P006', 1, 90000, 0, 90000),
('T011', 2, 'P007', 2, 40000, 0, 80000),
('T012', 1, 'P001', 5, 50000, 10, 225000);




--1.
SELECT 
    bd.branch_name,
    SUM(CASE WHEN im.transaction_type = 'IN' THEN im.quantity ELSE 0 END) AS total_incoming,
    SUM(CASE WHEN im.transaction_type = 'OUT' THEN im.quantity ELSE 0 END) AS total_outgoing,
    SUM(CASE WHEN im.transaction_type = 'EXP' THEN im.quantity ELSE 0 END) AS expired_items,
    -- Hitung sisa stok
    SUM(CASE WHEN im.transaction_type = 'IN' THEN im.quantity ELSE -im.quantity END) AS current_stock
FROM branch_details bd
JOIN inventory_movements im ON bd.branch_code = im.branch_code
-- Hapus filter CURRENT_DATE agar semua data muncul, atau filter ke tahun 2023
WHERE EXTRACT(YEAR FROM im.transaction_date) = 2023 
GROUP BY bd.branch_name;

--3.. 
SELECT 
    p1.product_name AS produk_1, 
    p2.product_name AS produk_2, 
    COUNT(*) AS jumlah_dibeli_bersama
FROM sales_line_items sli1
JOIN sales_line_items sli2 ON sli1.transaction_id = sli2.transaction_id 
    AND sli1.product_code < sli2.product_code
JOIN product_hierarchy p1 ON sli1.product_code = p1.product_code
JOIN product_hierarchy p2 ON sli2.product_code = p2.product_code
GROUP BY p1.product_name, p2.product_name
-- Ubah ke 1 agar pasangan produk apa pun yang muncul bersamaan terlihat
HAVING COUNT(*) >= 1 
ORDER BY jumlah_dibeli_bersama DESC;

--2. Staff performance 
SELECT 
    sr.staff_id,
    bd.branch_name,
    COUNT(st.transaction_id) AS total_transactions,
    SUM(st.total_amount) AS total_sales_amount,
    AVG(st.total_amount) AS avg_transaction_value,
    sr.performance_score
FROM staff_records sr
JOIN branch_details bd ON sr.branch_code = bd.branch_code
JOIN sales_transactions st ON sr.staff_id = st.staff_id
WHERE sr.resignation_date IS NULL 
  AND EXTRACT(YEAR FROM st.transaction_date) = 2023
GROUP BY sr.staff_id, bd.branch_name, sr.performance_score
ORDER BY total_sales_amount DESC;