SELECT * FROM projects;

SELECT state,count(*) as total_projects from crowdfunding.projects group by state order by total_projects desc;

select country,count(*) as total_projects from crowdfunding.projects group by country order by total_projects desc;

SELECT category_id, COUNT(*) AS total_projects FROM projects GROUP BY category_id order by total_projects desc;

SELECT location_id, COUNT(*) AS total_projects FROM projects GROUP BY location_id order by total_projects desc;

SELECT SUM(pledged) AS total_amount_raised FROM projects WHERE state = 'successful';

SELECT SUM(backers_count) AS total_backers FROM projects WHERE state = 'successful';

SELECT AVG((deadline - created_at) / 86400 ) AS avg_days FROM projects WHERE state = 'successful';

SELECT name, backers_count FROM projects WHERE state = 'successful' ORDER BY backers_count DESC LIMIT 10;

SELECT name, pledged FROM projects WHERE state = 'successful' ORDER BY pledged DESC LIMIT 10;

SELECT COUNT(CASE WHEN state = 'successful' THEN 1 END) * 100.0 / COUNT(*)  AS success_percentage FROM projects;

SELECT category_id, COUNT(CASE WHEN state = 'successful' THEN 1 END) * 100.0 / COUNT(*)  AS success_percentage 
FROM projects GROUP BY category_id;

SELECT
  YEAR(FROM_UNIXTIME(created_at)) AS year,
  MONTH(FROM_UNIXTIME(created_at)) AS month,
  COUNT(CASE WHEN state = 'successful' THEN 1 END) * 100.0 / COUNT(*) 
    AS success_percentage
FROM projects
GROUP BY
  YEAR(FROM_UNIXTIME(created_at)),
  MONTH(FROM_UNIXTIME(created_at)) order by success_percentage desc;

SELECT
  CASE
    WHEN goal < 5000 THEN 'Low'
    WHEN goal BETWEEN 5000 AND 20000 THEN 'Medium'
    ELSE 'High'
  END AS goal_range,
  COUNT(CASE WHEN state='successful' THEN 1 END) * 100.0 / COUNT(*) 
  AS success_percentage
FROM projects
GROUP BY goal_range;

SELECT
  goal,
  goal * 0.012 AS goal_usd
FROM projects;



