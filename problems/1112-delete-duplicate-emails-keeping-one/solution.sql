SELECT MIN(id) AS ID, email
from person
GROUP BY email
