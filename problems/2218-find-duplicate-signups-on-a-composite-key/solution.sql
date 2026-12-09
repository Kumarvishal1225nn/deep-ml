SELECT email,
signup_date,
COUNT(plan) AS copies,
COUNT(plan)-1 AS plane_minus FROM signups
GROUP BY email, signup_date
HAVING Count(plan)>=2