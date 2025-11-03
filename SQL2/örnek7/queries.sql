-- 1) film’leri rating’e göre grupla (her rating için film sayısı)
SELECT
  rating,
  COUNT(*) AS film_sayisi
FROM film
GROUP BY rating
ORDER BY film_sayisi DESC, rating;

-- 2) replacement_cost’a göre grupla; film sayısı > 50 olan değerleri listele
SELECT
  replacement_cost,
  COUNT(*) AS film_sayisi
FROM film
GROUP BY replacement_cost
HAVING COUNT(*) > 50
ORDER BY film_sayisi DESC, replacement_cost;

-- 3) customer tablosunda store_id bazında müşteri sayıları
SELECT
  store_id,
  COUNT(*) AS musteri_sayisi
FROM customer
GROUP BY store_id
ORDER BY store_id;

-- 4) city tablosunda country_id’ye göre gruplandır; en fazla şehir sayısı olan country_id (ve şehir sayısı)
SELECT
  country_id,
  COUNT(*) AS sehir_sayisi
FROM city
GROUP BY country_id
ORDER BY sehir_sayisi DESC
LIMIT 1;

