use jobs_2023;

/*In the job_postings_fact table count the number of job postings available for each country. Return job_country and the job count. Order by job_country in ascending order.*/
select job_country, count(job_id) 
from
	job_postings_fact
group by
	job_country
order by
	job_country;
    
    /*In the job_postings_fact table calculate the total sum of the average yearly salary (salary_year_avg) for all job postings that are marked as fully remote and divide it by the total count of salary_year_avg. 
    To get the total average yearly salary for fully remote jobs. Ensure to only include job postings where a yearly salary is specified (salary_year_avg IS NOT NULL).*/
    select * from job_postings_fact;
    
    select SUM(salary_year_avg) / count(salary_year_avg )  as total_average from job_postings_fact
    where job_work_from_home=TRUE and salary_year_avg is not null;
    
    
    /*In the job_postings_fact table, find the minimum and maximum yearly salaries (salary_year_avg) offered for job postings in locations that include ‘San Francisco’ in the location title. 
    The query should return two columns: 
    one for the minimum yearly salary and one for the maximum yearly salary, considering only job postings that specify a yearly salary (salary_year_avg IS NOT NULL).*/
    
select
	min(salary_year_avg),
    max(salary_year_avg)
from 
	job_postings_fact
where 
	job_location like '%San Francisco%' and salary_year_avg IS NOT NULL;
    
/*In the job_postings_fact table, determine the average yearly salaries (salary_year_avg) for ‘Data Scientist’ job postings, using the job_title_short column.
 Your query should return one column for the average yearly salary. Only include jobs that have a yearly salary (salary_year_avg IS NOT NULL).*/
 
 
 select job_title_short, avg(salary_year_avg) from job_postings_fact
 where job_title_short ='Data Scientist' and salary_year_avg IS NOT NULL;
 
 /*Using the job_postings_fact table, find the average, minimum, and maximum salary range for each job_title_short.
 Only include job titles with more than 1,000 job postings and group data by job_title_short . Order by job_title_short in ascending order.*/
 
 select job_title_short, avg(salary_year_avg), min(salary_year_avg), max(salary_year_avg) from job_postings_fact
 group by job_title_short
 having count(job_title_short)>'1000'
 order by job_title_short;
 
 /*In the job_postings_fact table list countries along with their average yearly salary (salary_year_avg) for job postings, where the average yearly salary exceeds $100,000.
 Group the results by job_country. Only get job postings where there is an average yearly salary included (salary_year_avg IS NOT NULL).*/
 select job_country, avg(salary_year_avg) from job_postings_fact
 where salary_year_avg IS NOT NULL
  group by job_country
 having  avg(salary_year_avg)>'100000'
 order by job_country;

 /*In the job_postings_fact table count the number of job postings for each location (job_location) that do NOT offer remote work. 
 Display the location and the count of non-remote job postings, and order the results by the count in descending order. Show locations where the average salary for non-remote jobs is above $70,000.*/
 select job_location, count(job_location) as remote_job_count from job_postings_fact
 where job_work_from_home = False 
 group by job_location 
 having avg(salary_year_avg) >'70000'
 order by  remote_job_count desc ;
 
 /*We’re going to check that all skills that do not have a category assigned to it.
 Get all skills from the skills_dim table that don’t have a type (aka this type column is null). Return the skill_id and skills.*/
 select skill_id, skills from skills_dim 
 where type is null;
 /*Identify all job postings that have neither an annual average salary (salary_year_avg) nor an average hourly wage (salary_hour_avg) in the job_postings_fact table. 
 Return the job_id, job_title, salary_year_avg, salary_hour_avg. This can be useful to look at postings where there’s no compensation. Order by job_id in ascending order.*/
 select job_id, job_title, salary_year_avg, salary_hour_avg from job_postings_fact
 where salary_year_avg is null and  salary_hour_avg is null;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 