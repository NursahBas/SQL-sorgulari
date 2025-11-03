SELECT 
    rental.rental_id,
    payment.payment_id,
    customer.first_name,
    customer.last_name,
    city.city,
    country.country
FROM customer
INNER JOIN rental ON rental.customer_id = customer.customer_id
INNER JOIN payment ON payment.customer_id = customer.customer_id
INNER JOIN address ON customer.address_id = address.address_id
INNER JOIN city ON address.city_id = city.city_id
INNER JOIN country ON city.country_id = country.country_id
ORDER BY rental.rental_id;
