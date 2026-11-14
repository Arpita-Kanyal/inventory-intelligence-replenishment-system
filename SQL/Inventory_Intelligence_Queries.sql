ALTER TABLE "inventory_data"
RENAME to inventory 

SELECT count(*) AS total_products
FROM inventory;

SELECT * FROM inventory 
LIMIT 10;

SELECT count(*) as actual_products
FROM inventory
where Product_Name is NOT NULL;

SELECT Reorder_Status, count(*) as product_count
FROM inventory
WHERE Product_Name is NOT NULL
group by Reorder_Status;

SELECT Product_Name, Suggested_Order_Units
FROM inventory
WHERE Product_Name is NOT NULL
ORDER by Suggested_Order_Units DESC
LIMIT 5;

SELECT Product_Name, Current_Stock_Units, Reorder_Point_Units, Suggested_Order_Units
FROM inventory
WHERE Product_Name is NOT NULL AND Reorder_Status = 'REORDER'
ORDER by Suggested_Order_Units DESC;

SELECT Product_Name, Inventory_Value_INR, typeof(Inventory_Value_INR) as data_type
from inventory
WHERE Product_Name is NOT NULL
LIMIT 10;

SELECT sum(CAST(Inventory_Value_INR as REAL)) as total_inventory_value
from inventory
WHERE Product_Name is NOT NULL;

SELECT
    Product_Name,
    Inventory_Value_INR,
    LENGTH(Inventory_Value_INR) AS value_length
FROM inventory
WHERE Product_Name IS NOT NULL
LIMIT 10;

SELECT
    SUM(
        CAST(
            REPLACE(
                REPLACE(Inventory_Value_INR, '₹', ''),
                ',', ''
            ) AS REAL
        )
    ) AS total_inventory_value
FROM inventory
WHERE Product_Name IS NOT NULL;

SELECT
    Category,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Inventory_Value_INR, '₹', ''),
                ',', ''
            ) AS REAL
        )
    ) AS category_inventory_value
FROM inventory
WHERE Product_Name IS NOT NULL
GROUP BY Category
ORDER BY category_inventory_value DESC;

SELECT
    Supplier,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Inventory_Value_INR, '₹', ''),
                ',', ''
            ) AS REAL
        )
    ) AS supplier_inventory_value
FROM inventory
WHERE Product_Name IS NOT NULL
GROUP BY Supplier
ORDER BY supplier_inventory_value DESC;

SELECT
    Product_Name,
    Inventory_Value_INR
FROM inventory
WHERE Product_Name IS NOT NULL
ORDER BY
    CAST(
        REPLACE(
            REPLACE(Inventory_Value_INR, '₹', ''),
            ',', ''
        ) AS REAL
    ) DESC
LIMIT 5;

SELECT
    Product_Name,
    Current_Stock_Units,
    Reorder_Point_Units,
    Stock_Position_Units,
    Suggested_Order_Units
FROM inventory
WHERE Product_Name IS NOT NULL
  AND Reorder_Status = 'REORDER'
ORDER BY Suggested_Order_Units DESC;

SELECT
    Product_Name,
    Supplier,
    Lead_Time_Days,
    Avg_Daily_Demand_Units
FROM inventory
WHERE Product_Name IS NOT NULL
ORDER BY Lead_Time_Days DESC
LIMIT 10;

SELECT
    ROUND(AVG(Avg_Daily_Demand_Units), 2) AS average_daily_demand,
    MIN(Avg_Daily_Demand_Units) AS minimum_daily_demand,
    MAX(Avg_Daily_Demand_Units) AS maximum_daily_demand,
    ROUND(AVG(Lead_Time_Days), 2) AS average_lead_time
FROM inventory
WHERE Product_Name IS NOT NULL;

SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN Product_Name IS NULL THEN 1 ELSE 0 END) AS missing_product_names,
    SUM(CASE WHEN Supplier IS NULL THEN 1 ELSE 0 END) AS missing_suppliers,
    SUM(CASE WHEN Lead_Time_Days IS NULL THEN 1 ELSE 0 END) AS missing_lead_times,
    SUM(CASE WHEN Avg_Daily_Demand_Units IS NULL THEN 1 ELSE 0 END) AS missing_demand_values
FROM inventory
WHERE Product_Name IS NOT NULL;

SELECT
    Product_Name,
    COUNT(*) AS occurrence_count
FROM inventory
WHERE Product_Name IS NOT NULL
GROUP BY Product_Name
HAVING COUNT(*) > 1;

SELECT
    Product_Name,
    Lead_Time_Days,
    Avg_Daily_Demand_Units,
    Current_Stock_Units
FROM inventory
WHERE Product_Name IS NOT NULL
  AND (
      Lead_Time_Days <= 0
      OR Avg_Daily_Demand_Units <= 0
      OR Current_Stock_Units < 0
  );