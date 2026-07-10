{{
    config(materialized='table')
}}

select
employee_id,
first_name,
last_name,
email,
phone_number,
hire_date,
job_id,
salary,
commission_pct,
manager_id,
department_id,
current_timestamp as load_time
from ods.hr.src_employees
where first_name is not null
and salary is not null