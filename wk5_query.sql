use task;

/* Retrieve a list of all employees along with their department names and locations. 
Include employees even if they are not assigned to any department. 
Return: employee_id, full_name, department_name, and location. */

select* from employees;
select* from departments;

select e.emp_id, e.emp_name, d.dept_name, d.location
from employees e
	left join departments d
		on e.dept_id = d.dept_id;
        
/* Find sales representatives who have achieved total sales greater than $50,000. Show 
their employee details along with their total sales amount. 
Return: employee_id, full_name, department, and total_sales. */

select* from sales_dt;

select s.employee_id, e.emp_name, d.dept_name, sum(s.total_amount) as total_sales
from employees as e
	inner join departments as d 
		on e.dept_id = d.dept_id
	inner join sales_dt as s
		on e.emp_id = s.employee_id
			group by e.emp_id,
            e.emp_name,
			d.dept_name
	having sum(s.total_amount) > 50000;
					
select 
 sum(total_amount) from sales_dt;

/* List all customers along with their total number of orders and average order value. 
Include customers who have never placed an order. 
Return: customer_id, customer_name, order_count, and avg_order_value. */

select* from customers_dt;

select c.customer_id,
		c.customer_name,
        count(s.sale_id) as order_count,
        round(coalesce(avg(s.total_amount),0),2) as avg_order_value
	from customers_dt as c
	left join sales_dt as s
			on c.customer_id = s.customer_id
	group by c.customer_id,
			c.customer_name;
            
/* Using a subquery, find departments that have an average salary higher than the 
company-wide average salary. 
Return: department_name, department_avg_salary, and company_avg_salary. 
(Concepts: Non-correlated subquery, aggregate functions)*/

select d.dept_name, 
avg(e.salary) as department_avg_salary,
(select avg(salary) from employees) as campany_avg_salary
from employees e 
join departments d
on e.dept_id = d.dept_id
group by d.dept_name
having avg(e.salary) > (select avg(salary) from employees);

select avg(salary) from employees;

/*Create a CTE that shows total sales and average sale amount for each product 
category. Then, from this CTE, identify categories that have an average sale amount 
greater than $1,000. 
Return: category, total_sales, avg_sale_amount, and number_of_orders. 
(Concepts: Common Table Expressions (CTEs), multiple JOINs, aggregate functions, 
HAVING clause)*/
select * from product_dt;

WITH CategorySales AS (
    SELECT
        p.category,
        SUM(s.total_amount) AS total_sales,
        AVG(s.total_amount) AS avg_sale_amount,
        COUNT(s.sale_id) AS number_of_orders
    FROM sales_dt s
    JOIN product_dt p
        ON s.product_id = p.product_id
    GROUP BY p.category
)

SELECT
    category,
    total_sales,
    avg_sale_amount,
    number_of_orders
FROM CategorySales
WHERE avg_sale_amount > 1000;

select * from product_dt;
select* from sales_dt;

/*List employees along with their manager's name (if they have one). For employees 
without managers, display 'No Manager'. Use a self-join on the employees table. 
Return: employee_name, job_title, manager_name, and department. 
(Concepts: Self-join, COALESCE, string functions from Week 4)*/

select* from employees;
select* from departments;
select* from customers_dt;

SELECT
    e.emp_name AS employee_name,
    d.dept_name as job_title,
   'No Manager' AS manager_name,
    d.dept_name AS department
FROM employees e
LEFT JOIN departments d
    ON e.dept_id = d.dept_id;
















