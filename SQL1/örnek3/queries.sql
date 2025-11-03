-- 1) country isimleri 'A' ile başlasın ve 'a' ile bitsin
-- Not: LIKE kalıpları büyük/küçük harfe duyarlıdır; baş harf büyük A, son harf küçük a aranır.
SELECT country
FROM country
WHERE country LIKE 'A%a'
ORDER BY country;

-- 2) country isimleri en az 6 karakter olsun ve 'n' harfi ile bitsin
SELECT country
FROM country
WHERE LENGTH(country) >= 6
  AND country LIKE '%n'
ORDER BY country;

-- 3) title içinde (büyük/küçük fark etmeksizin) en az 4 adet 'T' harfi geçen filmler
-- Yöntem: tüm başlığı küçült -> 't' harflerini sil -> uzunluk farkı >= 4 ise en az 4 't' vardır
SELECT title
FROM film
WHERE (LENGTH(LOWER(title)) - LENGTH(REPLACE(LOWER(title), 't', ''))) >= 4
ORDER BY title;

-- Alternatif (regex, case-insensitive): en az 4 kez 't' barındıranlar
-- SELECT title FROM film WHERE title ~* '(.*t.*){4,}';

-- 4) title 'C' ile başlasın, length > 90 ve rental_rate = 2.99 olan satırlar (tüm sütunlar)
SELECT *
FROM film
WHERE title LIKE 'C%'
  AND length > 90
  AND rental_rate = 2.99
ORDER BY title;
