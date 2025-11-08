### Day 6 (09/11): GROUP BY Clause

--**Topics:** GROUP BY, aggregating by categories

### Practice Questions:

1. Count the number of patients by each service.
2. Calculate the average age of patients grouped by service.
3. Find the total number of staff members per role.


1 select count(patient_id) as number_of_patients from patients group by service;

2 select avg(age) as avg_age from patients group  by service;


3 select count(staff_id) as total_staff_number from staff group by role;

--### Daily Challenge:

---**Question:** For each hospital service, calculate the total number of patients admitted, 
--total patients refused, and the admission rate (percentage of requests that were admitted).
--Order by admission rate descending.

select *from services_weekly;


select sum(patients_admitted) as total_number_patients,sum(patients_refused) as total_patients_refused,
sum(patients_admitted)*100/ sum(patients_refused) as admission_rate
from services_weekly group by service order by admission_rate desc;
















