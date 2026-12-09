SELECT
    signup_id,
    LOWER(TRIM(email)) AS email
FROM signups
WHERE LOWER(TRIM(email)) LIKE '%@gmail.com';
