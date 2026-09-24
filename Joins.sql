
/*Retrieve a list of job titles (job_title from the job_posting_fact table) with their corresponding company names (name from the company_dim table).
Get the job_id, job_location, and job_posted_date.
Only include job postings that have a matching company record in company_dim.
Only return job postings that have the ‘Data Scientist' as the job title (job_title_short).
Order by the job posted date in descending order.*/

select  job_postings_fact.job_id,
		job_postings_fact.job_title,
        job_postings_fact.job_location,
        job_postings_fact.job_posted_date
from job_postings_fact 
inner join company_dim on company_dim.company_id = job_postings_fact.company_id
where job_postings_fact.job_title_short = 'Data Scientist'
order by  job_postings_fact.job_posted_date desc;

/*Fetch all job postings, including their job_id, job_title, job_locaiton and the names of the skills required (skills); even if no skills are listed for a job.
Ensure that the job has a location that includes the words 'New York' and also offers health insurance.
Use the job_postings_fact, skills_job_dim, and skills_dim tables.
Order by job_id in descending order.*/
select 
	job_postings_fact.job_id, 
    job_postings_fact.job_title, 
    skills_dim.skills 
from 
	job_postings_fact 
inner join skills_job_dim on skills_job_dim.job_id= job_postings_fact.job_id 
inner join skills_dim on skills_job_dim.skill_id =skills_dim.skill_id
where job_postings_fact.job_location like '%New York%' 
and job_postings_fact.job_health_insurance= true
order by job_id desc;

/*Identify the most in-demand skills for jobs that offer remote work and have an average yearly salary above $100,000. 
Focus on counting how many job postings mention each skill, so you can determine which skills are most valuable in the high-paying remote job market. 
Return the skill name (skills) and the number of job postings that mention each skill, ordered by the number of job postings in descending order.*/
select
	skills_dim.skills ,
	count(job_postings_fact.job_id) as number_of_postings
     
from 
	job_postings_fact 
inner join skills_job_dim on skills_job_dim.job_id= job_postings_fact.job_id 
inner join skills_dim on skills_job_dim.skill_id =skills_dim.skill_id
where job_postings_fact.job_work_from_home=true and job_postings_fact.salary_year_avg>100000
group by skills_dim.skills
order by  number_of_postings desc;















