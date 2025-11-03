-- film tablosundaki replacement_cost kolonundaki birbirinden farklı değerleri listele
SELECT DISTINCT replacement_cost
FROM film
ORDER BY replacement_cost;

-- film tablosunda kaç farklı replacement_cost değeri var?
SELECT COUNT(DISTINCT replacement_cost) AS distinct_replacement_cost_count
FROM film;

-- T ile başlayan ve rating'i G olan film sayısı
SELECT COUNT(*) AS count_films_starting_T_and_rating_G
FROM film
WHERE title LIKE 'T%' 
  AND rating = 'G';

-- country tablosunda 5 karakterden oluşan ülke sayısı
SELECT COUNT(*) AS five_char_countries
FROM country
WHERE LENGTH(country) = 5;

-- city tablosunda adı R veya r harfi ile biten şehir sayısı
SELECT COUNT(*) AS cities_ending_with_R
FROM city
WHERE city ILIKE '%r';
