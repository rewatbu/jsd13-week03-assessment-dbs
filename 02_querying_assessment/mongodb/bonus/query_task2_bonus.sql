-- Task 2 Bonus: Shift Activity Report
-- Jane Doe has an upcoming performance review and the manager wants to look at her order history
-- ahead of the meeting. They only need to see when each order was placed and what it was worth —
-- no other details are required for this particular review.
--
-- The dataset is identical in PostgreSQL — the same business insight can be retrieved.
--
-- Hint: Write a query to find the order_date and total_price from the Orders table
-- for all orders handled by Jane Doe. You will need to join with the Staff table
-- to filter by the staff member's name.

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
-- >> We want to see all of the orders and their total price handled by Jane Doe
-- .. Two table are needed: an orders table and a staff table
-- .. INNER JOIN will be used to join two tables
-- .. The query table will only shows order_date and total_price of each order
-- .. that only associated with Jane Doe

SELECT orders.order_date, orders.total_price
FROM orders
JOIN staff
ON orders.staff_id = staff.staff_id
WHERE staff.first_name = 'Jane' and staff.last_name = 'Doe'
ORDER BY order_date;
