--En yüksek rental_rate değerine sahip kaç film var?
SELECT COUNT(*) AS en_yuksek_rental_rate_film_sayisi
FROM film
WHERE rental_rate = (SELECT MAX(rental_rate) FROM film);


--En düşük rental_rate’e sahip tüm filmler
SELECT film_id, title, rental_rate, replacement_cost
FROM film
WHERE rental_rate = (SELECT MIN(rental_rate) FROM film)
ORDER BY title;

--En düşük replacement_cost’a sahip tüm filmler
SELECT film_id, title, rental_rate, replacement_cost
FROM film
WHERE replacement_cost = (SELECT MIN(replacement_cost) FROM film)
ORDER BY title;

--En çok işlem yapan tüm müşteriler (eşitlikleri dahil et)
WITH c AS (
  SELECT p.customer_id, COUNT(*) AS islem_sayisi
  FROM payment p
  GROUP BY p.customer_id
),
m AS (
  SELECT MAX(islem_sayisi) AS max_islem FROM c
)
SELECT cu.customer_id, cu.first_name, cu.last_name, c.islem_sayisi
FROM c
JOIN m ON c.islem_sayisi = m.max_islem
JOIN customer cu ON cu.customer_id = c.customer_id
ORDER BY cu.last_name, cu.first_name;
