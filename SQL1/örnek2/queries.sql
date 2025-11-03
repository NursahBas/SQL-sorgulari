-- 1) replacement_cost değeri 12.99 ile 16.99 arasında olan filmleri listele
-- BETWEEN kullanımı: alt ve üst sınır dahil edilir
SELECT *
FROM film
WHERE replacement_cost BETWEEN 12.99 AND 16.99
ORDER BY replacement_cost;

-- 2) first_name sütununda 'Penelope', 'Nick' veya 'Ed' olan aktörleri listele
-- IN operatörü: birden fazla değeri hızlıca kontrol etmek için kullanılır
SELECT first_name, last_name
FROM actor
WHERE first_name IN ('Penelope', 'Nick', 'Ed')
ORDER BY first_name;

-- 3) rental_rate 0.99, 2.99, 4.99 ve replacement_cost 12.99, 15.99, 28.99 olan filmleri listele
-- IN operatörü ile çoklu değer koşulları
SELECT *
FROM film
WHERE rental_rate IN (0.99, 2.99, 4.99)
  AND replacement_cost IN (12.99, 15.99, 28.99)
ORDER BY rental_rate, replacement_cost;
