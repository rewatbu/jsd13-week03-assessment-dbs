-- Task 4: Supplier Dependency Check
-- The manager has just heard that 'Freshest Farm Produce' may be delayed on their next delivery.
-- Before deciding whether to source from an alternative supplier, they need to know exactly
-- which ingredients depend on that supplier, so they can assess the impact on the menu.
--
-- Hint: Write a query to find the names of all ingredients supplied by 'Freshest Farm Produce'.

-- Bonus: The dataset is identical in the MongoDB database, meaning the same business insight can be retrieved.
-- Write the equivalent query for MongoDB. See query_task4_bonus.mongodb.js

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
-- >> This query needs to link two tables: ingredients and Suppliers
-- .. We need to list all ingredients sourced from the Freshest Farm Produce supplier
-- .. The query will include name of the ingredient, stock_level, and unit to help in decision making
-- .. The query could use either INNER JOIN or LEFT JOIN which will get the same result

SELECT i.name, i.stock_level, i.unit, s.name
FROM ingredients AS i
LEFT JOIN Suppliers AS s
ON i.supplier_id = s.supplier_id
WHERE s.name = 'Freshest Farm Produce';