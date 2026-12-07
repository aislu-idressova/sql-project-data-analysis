/*
Answer: What are the top skills based on salary?
- Look at the average salary associated with each skill dor Data Scientist positions
- Focuses on roles with specified salaries, regardless of location
- Why? It reveals how different skills impact salary levels for Data Scientist and 
helps identify the most financially rewarding skills to acquire or improve

*/

SELECT 
skills,
ROUND(AVG(salary_year_avg),0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id 
WHERE job_title = 'Data Scientist' AND 
salary_year_avg IS NOT NULL AND
job_work_from_home = True
GROUP BY skills 
ORDER BY avg_salary DESC
LIMIT 25;

/*
Here is a breakdown for top paying skills for Data Scientists based on average salaries

 Main takeaways
I would highlight four major findings from this dataset:
1. Specialization pays: Less common programming languages and specialized technologies appear among the highest-paying skills.
2. Data infrastructure matters: Database technologies such as Neo4j and Cassandra are associated with particularly high average salaries.
3. AI expertise is becoming valuable: Hugging Face and DataRobot demonstrate the relevance of AI and machine learning platforms.
4. Soft and business skills matter: PowerPoint, Jira, and SAP suggest that high-paying positions may involve business communication, project management, and enterprise-level responsibilities.


[
  {
    "skills": "php",
    "avg_salary": "183333"
  },
  {
    "skills": "html",
    "avg_salary": "183333"
  },
  {
    "skills": "crystal",
    "avg_salary": "183310"
  },
  {
    "skills": "neo4j",
    "avg_salary": "177207"
  },
  {
    "skills": "cassandra",
    "avg_salary": "173714"
  },
  {
    "skills": "powerpoint",
    "avg_salary": "171500"
  },
  {
    "skills": "sap",
    "avg_salary": "161780"
  },
  {
    "skills": "julia",
    "avg_salary": "157500"
  },
  {
    "skills": "node.js",
    "avg_salary": "156107"
  },
  {
    "skills": "vue",
    "avg_salary": "156107"
  },
  {
    "skills": "aurora",
    "avg_salary": "155000"
  },
  {
    "skills": "ruby",
    "avg_salary": "154500"
  },
  {
    "skills": "mongodb",
    "avg_salary": "151708"
  },
  {
    "skills": "jira",
    "avg_salary": "150324"
  },
  {
    "skills": "hugging face",
    "avg_salary": "150000"
  },
  {
    "skills": "fastapi",
    "avg_salary": "148000"
  },
  {
    "skills": "vba",
    "avg_salary": "146876"
  },
  {
    "skills": "c",
    "avg_salary": "146471"
  },
  {
    "skills": "datarobot",
    "avg_salary": "145833"
  },
  {
    "skills": "javascript",
    "avg_salary": "145417"
  },
  {
    "skills": "powershell",
    "avg_salary": "145000"
  },
  {
    "skills": "visual basic",
    "avg_salary": "145000"
  },
  {
    "skills": "scala",
    "avg_salary": "144576"
  },
  {
    "skills": "plotly",
    "avg_salary": "143750"
  },
  {
    "skills": "pyspark",
    "avg_salary": "142905"
  }
]
*/