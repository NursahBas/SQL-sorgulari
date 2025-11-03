-- İsim dağılımı: baş harfe göre kaç kişi var?
SELECT LEFT(name,1) AS initial, COUNT(*) 
FROM employee
GROUP BY LEFT(name,1)
ORDER BY initial;

-- Domain dağılımı: hangi e-posta alan adı kaç adet?
SELECT split_part(email,'@',2) AS domain, COUNT(*)
FROM employee
GROUP BY split_part(email,'@',2)
ORDER BY COUNT(*) DESC;

-- Doğum yılına göre sayım:
SELECT EXTRACT(YEAR FROM birthday) AS year, COUNT(*)
FROM employee
GROUP BY EXTRACT(YEAR FROM birthday)
ORDER BY year;

-- Ör: adı A ile başlayanlar (etkilenecek satırlar)
SELECT id, name, email
FROM employee
WHERE name ILIKE 'A%';

-- Ör: adı A ile başlayanların e-postasını küçük harfe çevir
UPDATE employee
SET email = LOWER(email)
WHERE name ILIKE 'A%'
RETURNING id, name, email;

-- PROVA: Gerçekten kimi sileceksin?
SELECT id, name, email
FROM employee
WHERE split_part(email,'@',2) ILIKE 'yahoo.%';

-- SİL ve hangi satırlar silindiğini gör:
DELETE FROM employee
WHERE split_part(email,'@',2) ILIKE 'yahoo.%'
RETURNING id, name, email;

-- id aralığı sende var mı? Varsa domain normalize et:
UPDATE employee
SET email = REGEXP_REPLACE(email, '@.*$', '@example.com')
WHERE id BETWEEN 1 AND 10
RETURNING id, email;

-- 1990 öncesi doğanlara etiket:
UPDATE employee
SET name = name || ' (Senior)'
WHERE birthday < DATE '1990-01-01'
RETURNING id, name, birthday;

-- Gmail kullananların adını Baş Harf Büyük yap:
UPDATE employee
SET name = INITCAP(name)
WHERE email ILIKE '%@gmail.com'
RETURNING id, name, email;

-- id tek olanların doğum gününü +1 gün kaydır:
UPDATE employee
SET birthday = birthday + INTERVAL '1 day'
WHERE (id % 2) = 1
RETURNING id, birthday;
