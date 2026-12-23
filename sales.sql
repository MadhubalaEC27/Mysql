USE management;
SELECT * FROM sales_performance_analysis_50_records;
rename table sales_performance_analysis_50_records to sales_data;
select count(Order_ID) from sales_data;
select avg(Quantity) from sales_data;
select min(Profit) from sales_data;
select max(Profit) from sales_data;
USE management; -- Change to your database name if different

INSERT INTO sales_data (
    Order_ID, Order_Date, Month, Region, City, Customer_ID, Customer_Segment,
    Product, Category, Sales_Channel, Quantity, Unit_Price, Discount_Pct,
    Sales_Revenue, Cost, Profit, Profit_Margin_Pct, Payment_Mode, Order_Status
)
VALUES
    ('ORD-10051', '2026-04-02', '2026-04', 'North',   'Chennai',    'CUST-1004', 'Consumer',       'Smartphone',      'Electronics',   'Online',       2, 18000.00, 0.05, 34200.00, 25920.00,  8280.00, 0.2421, 'UPI',              'Completed'),
    ('ORD-10052', '2026-04-05', '2026-04', 'West',    'Coimbatore', 'CUST-1012', 'Corporate',      'Laptop',          'Electronics',   'Retail Store', 1, 52000.00, 0.00, 52000.00, 39000.00, 13000.00, 0.2500, 'Credit Card',      'Completed'),
    ('ORD-10053', '2026-04-09', '2026-04', 'South',   'Madurai',    'CUST-1018', 'Small Business', 'Smart TV',        'Electronics',   'Mobile App',   1, 32000.00, 0.10, 28800.00, 23680.00,  5120.00, 0.1778, 'Debit Card',       'Completed'),
    ('ORD-10054', '2026-04-14', '2026-04', 'Central', 'Trichy',     'CUST-1021', 'Consumer',       'Washing Machine', 'Appliances',    'Online',       1, 24000.00, 0.05, 22800.00, 18240.00,  4560.00, 0.2000, 'Net Banking',      'Shipped'),
    ('ORD-10055', '2026-04-18', '2026-04', 'West',    'Salem',      'CUST-1025', 'Consumer',       'Sofa Set',        'Furniture',     'Retail Store', 1, 28000.00, 0.10, 25200.00, 18200.00,  7000.00, 0.2778, 'Credit Card',      'Completed'),
    ('ORD-10056', '2026-04-22', '2026-04', 'North',   'Vellore',    'CUST-1030', 'Small Business', 'Air Purifier',    'Home & Living', 'Online',       2, 11000.00, 0.00, 22000.00, 14300.00,  7700.00, 0.3500, 'UPI',              'Completed'),
    ('ORD-10057', '2026-04-27', '2026-04', 'South',   'Tirunelveli','CUST-1033', 'Consumer',       'Microwave Oven',  'Appliances',    'Mobile App',   1,  9500.00, 0.05,  9025.00,  6460.00,  2565.00, 0.2842, 'Cash on Delivery', 'Returned');


SELECT *FROM sales_data WHERE Month = '2026-04'
LIMIT 7;