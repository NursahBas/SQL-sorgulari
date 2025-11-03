SELECT first_name, COUNT(*) 
FROM actor
GROUP BY first_name
ORDER BY COUNT(*) DESC;
