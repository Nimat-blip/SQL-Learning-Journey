USE task;
select* from employee_data;

/* 1 Format employee names to proper case (First Last) and create standardized email 
addresses using first.last@company.com format. Return employee_id, 
formatted_name, and standardized_email. */
select employee_id, concat(upper(substr(first_name,1, 1)),
							lower(substr(first_name, 2)), ' ',
                            upper(substr(last_name,1, 1)),
							lower(substr(last_name, 2))
						) as formatted_name,
					concat(lower(first_name), '.',
							lower(last_name), 
                            '@company.com'
						) as standardized_email
		from employee_data;
                    
/* 2 Calculate each employee's tenure in complete years. Categorize salaries: 
● 'High (>80K)' 
● 'Medium (60-80K)' 
● 'Low (<60K)' 
Return employee_id, years_tenure, salary_category, and department. */

select employee_id,
		timestampdiff(year, hire_date, curdate()) as years_tenure,
				case 
					when salary > 80000 then 'High (>80K)'
                    when salary >= 60000 and 
						salary <=80000 then 'Medium (60-80k)'
					else 'Low (<60K)'
				end as salary_category,
		department
	from employee_data;
    
/* 3 For each department, calculate: 
● Employee count 
● Average salary (rounded) 
● Total salary budget 
● Highest paid employee 
Return comprehensive department summary.*/

select department,
		count(employee_id) as employee_count,
        round(avg(salary), 2) as average_salary,
        sum(salary) as total_salary_budget,
        max(salary) as highest_paid_employee
	from employee_data
group by department
order by total_salary_budget desc;

/* 4 Calculate delivery time in days for completed orders. Identify late deliveries (>10 
days) and calculate average delivery time by region. 
Return: region, avg_delivery_days, late_orders_count.*/

select* from customer_orders;
select region,
		round(avg(datediff(delivery_date, order_date)), 2
			) as avg_delivery_days,
		sum(
			case 
				when datediff(delivery_date, order_date) > 10
														then 1
                                                        else 0
								end
                            ) as late_orders_count
					from customer_orders
                    where order_status = 'Delivered'
                    and delivery_date is not null
                    group by region
                    order by avg_delivery_days desc;
                    
/* 5 Identify orders with quantities greater than 20 and apply a 15% discount. Calculate 
the discounted total for each bulk order. 
Return: order_id, product_name, quantity, original_total, discounted_total.*/

select* from customer_orders;

select order_id,
		product_name,
        quantity,
        quantity * unit_price as original_total,
        case
			when quantity > 20
				then (quantity * unit_price) * 0.85
					else quantity * unit_price
				end as discounted_total
		from customer_orders
        where quantity > 20;

/* 6 Insert 3 new employees with realistic data. Include a mix of departments and verify 
the insertions with a SELECT query showing the new employees.*/

select* from employee_data;

INSERT INTO employee_data
			(employee_id, first_name, last_name, email, phone, salary, hire_date, department)
		VALUES
        (51, 'Micheal', 'Johnson', 'micheal.johnson@company.com', '555-897-2543', 72000, '2024-03-15', 'IT'),
          (52, 'Adewale', 'Grace', 'adewale.grace@company.com', '555-856-2023', 58000, '2023-07-10', 'Marketing'),
            (53, 'Eunice', 'Asabi', 'eunice.asabi@company.com', '555-767-0971', 63000, '2025-01-20', 'Sales');
			
                    

                    
                    
                    
                    
                    
                    
                    
                    
                    
