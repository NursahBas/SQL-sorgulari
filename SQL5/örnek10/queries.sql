--Şehirleri ve varsa karşılık gelen ülkeyi gösterir.Eşleşmeyen şehir olsa bile listelenir.
SELECT 
    city.city,
    country.country
FROM city
LEFT JOIN country
ON city.country_id = country.country_id
ORDER BY country.country, city.city;


--Ödemeleri merkeze alır, payment tablosu tam, müşteri eşleşmezse NULL olur.
SELECT 
    payment.payment_id,
    customer.first_name,
    customer.last_name
FROM customer
RIGHT JOIN payment
ON customer.customer_id = payment.customer_id
ORDER BY payment.payment_id;

--Her iki tarafın da tüm kayıtlarını gösterir.Eşleşmeyen taraf NULL döner

SELECT 
    rental.rental_id,
    customer.first_name,
    customer.last_name
FROM customer
FULL JOIN rental
ON customer.customer_id = rental.customer_id
ORDER BY rental.rental_id NULLS LAST;
