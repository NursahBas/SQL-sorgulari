--1 title için
SELECT title, length
FROM film
WHERE title ILIKE '%n'            -- 'n' ile biter (büyük/küçük harf duyarsız)
ORDER BY length DESC, title ASC    -- en uzunlar
LIMIT 5;                           -- ilk 5


--Title’ı ‘n’ ile biten en kısa filmlerden 2. beşli (6–10. kayıtlar)
SELECT title, length
FROM film
WHERE title ILIKE '%n'
ORDER BY length ASC, title ASC     -- en kısadan büyüğe
OFFSET 5                           -- ilk 5 (1–5) atla
LIMIT 5;                           -- sonraki 5 (6–10)


--store_id = 1 olan müşteriler içinde, last_name azalan sıralamada ilk 4 kayıt
SELECT customer_id, first_name, last_name, store_id
FROM customer
WHERE store_id = 1
ORDER BY last_name DESC, first_name DESC
LIMIT 4;
