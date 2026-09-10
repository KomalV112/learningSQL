
--In the job_postings_fact table get the columns job_id, job_title_short , job_location , and job_via columns. And order it in ascending order by job_location.
select 
	job_id, 
	job_title_short , 
	job_location, 
	job_via 
from 
	job_postings_fact 
order by 
	job_location asc;

--In the job_postings_fact table get the columns job_id, job_title_short , job_location , and job_via columns. And order it in descending order by job_title_short.
select 
	job_id, 
	job_title_short , 
	job_location, 
	job_via 
from 
	job_postings_fact 
order by 
	job_location desc;


--Look at only the first 10 entries for a query in the job_postings_fact table that returns job_id, job_title_short, job_location, job_via columns. Order by the job_location in ascending order.*/


select 
	job_id, 
	job_title_short , 
	job_location, 
	job_via 
from 
	job_postings_fact 
order by 
	job_location asc
limit 10;

--Get the unique job locations in the job_postings_fact table. Return the results in alphabetical order.

SELECT DISTINCT(job_location) 
FROM 
	job_postings_fact
order by job_location asc;


--In the job_postings_fact table get the columns job_id, job_title_short , job_location , job_via , and salary_year_avg columns. Order by job_id in ascending order. And only look at rows where job_title_short is ‘Data Engineer’.

SELECT 
	job_id, 
	job_title_short ,
	job_location , 
	job_via, 
	salary_year_avg 
FROM j
	ob_postings_fact
WHERE 
	job_title_short ='Data Engineer'
ORDER BY job_id asc;