# Introduction
Dive into the data job market! Focusing on data scientist roles, this project explores top-paying
jobs,
in-demand skills, and where high
demand meets high salary in data science.
• SQL queries? Check them out here: 
[project_sql folder](/project_sql/)
# Background

Driven by a quest to navigate the data scientist job market more effectively, this project was born from a desire to pinpoint top-paid and in-demand skills, streamlining others work to find optimal jobs.

### The questions I wanted to answer through my SQL queries were:
1. What are the top-paying data scientist jobs?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data scientists?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?
# Tools I used
For my deep dive into the data science job market, I harnessed the power of several key tools:
- ***SQL***: The backbone of my analysis, allowing me to query the database and unearth critical insights.
- ***PostgreSQL***: The chosen database management system, ideal for handling the job posting data.
- ***Visual Studio Code:*** My go-t for database management and executing SQL queries.
- ***Git & GitHub:*** Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.

# The Analysis

Each query for this project aimed at investigating specific aspects of the data science job market.
Here's how I approached each question:
### 1. Top Paying Data Scientist Jobs
To identify the highest-paying roles, I filtered data scientist positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field. 

```
SELECT
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM 
    job_postings_fact

LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE 
    job_title_short = 'Data Scientist' AND
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
ORDER BY 
    salary_year_avg DESC
LIMIT 10;
```

### Key insights
- Python is the most demanded skill.

Python appears in 5 out of 7 job postings (71.4%). This demonstrates its importance in high-paying Data Scientist positions.

- SQL is equally important.

SQL appears in 4 out of 7 postings (57.1%). Its strong presence highlights the importance of database management, data extraction, and querying.

- Cloud computing skills are valuable.

AWS appears in 3 postings, while GCP appears in 2. Azure also appears in the dataset. Knowledge of cloud infrastructure is therefore relevant to these senior positions.

![Top Paying Roles](assets/graph.png)

# What I learned
Throughout this adventure, I've turbocharged my SQL toolkit with some serious firepower:
- ***Complex Query Crafting:** Mastered the art
of advanced SQL, merging tables like a pro and wielding WITH clauses for ninja-level temp table maneuvers.
- ***Data Aggregation:** Got cozy with GROUP BY and turned aggregate functions like COUNT) and AVG () into my data-summarizing sidekicks. I
- **1 Analytical Wizardry:** Leveled up my real-world puzzle-solving skills, turning questions into actionable, insightful SQL queries.
# Conclusions 
This project enhanced my SQL skills and provided valuable insights into the data scientist job market. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. Aspiring data scientists can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlights the importance of continuous learning and adaptation to emerging trends in the field of data science.


