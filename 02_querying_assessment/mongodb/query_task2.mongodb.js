// Task 2: Shift Activity Report
// Jane Doe has an upcoming performance review and the manager wants to look at her order history
// ahead of the meeting. They only need to see when each order was placed and what it was worth —
// no other details are required for this particular review.
//
// Hint: Write a query to find all orders handled by the staff member "Jane Doe".
// Your query should only return the order_date and total_price fields for these orders.

// Bonus: The dataset is identical in the PostgreSQL database, meaning the same business insight can be retrieved.
// Write the equivalent query for PostgreSQL. See query_task2_bonus.sql

// ---------------------------------------------------------------
// Your thinking process (required)
// ---------------------------------------------------------------
// Before writing your query, explain in your own words how you
// interpreted the task, what data you need, which collection(s)
// are involved, and what MongoDB concepts you plan to use.
// Write in English or Thai. Do not skip this step.
//
// Your thinking:
//  - The manager wants the information about total worth of his staffs from the order history
//  - All require data could be retrieve from the orders collection
//  - We can extract the data from the staff collection first to get the _id of the staff by staff's name
//  - This problem will need to filter a staff and aggregate the total price from all orders associated with that staff
//  - We saved the _id of the staff in a variable and then used it to filter the orders of that staff
//  - There would be a problem if there are more than one staff who named "Jane doe"
//  - How to format a date field?

use("chrome-burger-db");

const staffId = db.staff.findOne({ first_name: "Jane", last_name: "Doe"}, { _id: 1});

// This query is to find all Jane's orders showing order_date and total_price
db.orders.find( 
    { "staff.staff_id": staffId._id },
    { _id: 0, order_date: 1, total_price: 1}
);

// This query is to sum the total price from all Jane's orders
db.orders.aggregate([
    { $match: { "staff.staff_id": staffId._id } },
    { $group: { _id: { firstName: "$staff.first_name", lastName: "$staff.last_name" }, total_worth: {$sum: "$total_price"}}}
]);
// The total_worth is 195.50