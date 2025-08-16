-- Ex (https://datalemur.com/questions/total-utilization-time)
SELECT SUM(
            next_time::date - status_time::date
          ) as total_uptime_days
FROM (
      SELECT server_id,
       status_time,
       ROW_NUMBER() OVER( PARTITION BY server_id ORDER BY status_time) AS rank_time,
       LEAD(status_time) OVER(PARTITION BY server_id ORDER BY status_time) as next_time
FROM server_utilization
group by server_id, status_time, session_status
order by server_id, status_time 
      ) as a
WHERE rank_time % 2 <> 0
-- Ex 2 (https://www.hackerrank.com/challenges/the-company/problem?isFullScreen=true)
/*
Enter your query here.
*/
Select c.company_code,
       c.founder,
       COUNT(DISTINCT l.lead_manager_code),
       COUNT(DISTINCT s.senior_manager_code),
       COUNT(DISTINCT m.manager_code),
       COUNT(DISTINCT e.employee_code )    
From company as c
JOIN lead_manager as l
ON c.company_code = l.company_code
JOIN senior_manager as s
ON c.company_code = s.company_code
JOIN manager as m
ON c.company_code = m.company_code
JOIN employee as e
ON c.company_code = e.company_code
GROUP BY c.company_code,
         c.founder
ORDER BY c.company_code ASC


