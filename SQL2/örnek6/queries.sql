-- 1) rental_rate ortalaması nedir?
SELECT ROUND(AVG(rental_rate), 2) AS avg_rental_rate
FROM film;
-- Açıklama: Tüm filmlerin rental_rate değerlerinin ortalamasını 2 ondalıkla verir.

-- 2) Kaç film 'C' harfi ile başlar?
SELECT COUNT(*) AS films_starting_with_C
FROM film
WHERE title ILIKE 'C%';
-- Açıklama: ILIKE büyük/küçük harf duyarsızdır; 'C' veya 'c' ile başlayanları sayar.

-- 3) rental_rate = 0.99 olan filmler içinde en uzun film kaç dakikadır?
SELECT MAX(length) AS max_length_minutes
FROM film
WHERE rental_rate = 0.99;
-- Açıklama: Şarta uyan filmlerde length sütununun maksimumunu (dakika) döndürür.

-- 4) length > 150 olan filmlerde kaç farklı replacement_cost vardır?
SELECT COUNT(DISTINCT replacement_cost) AS distinct_replacement_cost_over_150
FROM film
WHERE length > 150;
-- Açıklama: 150 dakikadan uzun filmlerde replacement_cost’un benzersiz sayısını verir.
