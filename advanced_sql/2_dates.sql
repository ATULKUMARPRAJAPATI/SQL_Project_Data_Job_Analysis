SELECT job_posted_date
from job_postings_fact
limit 10;

SELECT 
    job_title_short AS title,
    job_location AS location,
    job_posted_date::DATE  AS date 
FROM
    job_postings_fact;

SELECT 
    job_title_short AS title,
    job_location AS location,
    job_posted_date AS date 
FROM
    job_postings_fact;

SELECT 
    job_title_short AS title,
    job_location AS location,
    job_posted_date  AS date_TIME
FROM
    job_postings_fact
LIMIT 5;

SELECT 
    job_title_short AS title,
    job_location AS location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_TIME
FROM
    job_postings_fact
LIMIT 5;

SELECT 
    job_title_short AS title,
    job_location AS location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_TIME,
    EXTRACT (MONTH FROM job_posted_date) AS date_month
FROM
    job_postings_fact
LIMIT 5;

SELECT 
    COUNT(job_id) AS job_posted_count,
    EXTRACT(MONTH FROM job_posted_date) AS month 
FROM 
    job_postings_fact
WHERE 
    job_title_short = 'Data Analyst'
GROUP BY 
    month
ORDER BY 
    job_posted_count ASC;