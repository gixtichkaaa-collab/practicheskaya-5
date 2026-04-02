ALTER TABLE usr
ADD COLUMN payment INTEGER;

UPDATE usr SET payment = -150000 WHERE id = 1;
UPDATE usr SET payment = -50000 WHERE id = 2;
UPDATE usr SET payment = -10000 WHERE id = 3;
UPDATE usr SET payment = -70000 WHERE id = 4;
UPDATE usr SET payment = -200000 WHERE id = 5;

UPDATE usr SET payment = 50000 WHERE id = 6;
UPDATE usr SET payment = 120000 WHERE id = 7;
UPDATE usr SET payment = 30000 WHERE id = 8;
UPDATE usr SET payment = 75000 WHERE id = 9;
UPDATE usr SET payment = 200000 WHERE id = 10;

UPDATE usr
SET payment = payment * 1.10
WHERE payment < 50000 AND payment IS NOT NULL;

SELECT id, first_name, last_name, payment FROM usr;

SELECT first_name, last_name
FROM usr
WHERE payment IS NULL
ORDER BY last_name, first_name;

UPDATE usr
SET payment = 0
WHERE payment IS NULL;

ALTER TABLE usr
ALTER COLUMN payment SET NOT NULL;

SELECT id, payment FROM usr;

WITH min_payments AS (
    SELECT id
    FROM usr
    ORDER BY payment ASC
    LIMIT 3
)
UPDATE usr
SET payment = payment * 1.05
WHERE id IN (SELECT id FROM min_payments);

SELECT id, payment FROM usr ORDER BY payment;

WITH top_payments AS (
    SELECT id
    FROM usr
    ORDER BY payment DESC
    LIMIT 5
)
UPDATE usr
SET payment = payment - 10000
WHERE id IN (SELECT id FROM top_payments);

SELECT id, payment FROM usr ORDER BY payment DESC;

UPDATE usr
SET payment = payment + 30000
WHERE id IN (5, 7);

SELECT id, payment FROM usr WHERE id IN (5,7);

DELETE FROM usr
WHERE payment < 0;

SELECT id, first_name, last_name, payment
FROM usr
ORDER BY payment;

INSERT INTO usr (id, first_name, middle_name, last_name, e_mail, birth_date, payment)
VALUES (21, 'Сергей', 'Иванович', 'Стариков', 'starikov@my.example.com',
        TIMESTAMP '1900-01-01 00:00:00', 50000);

SELECT id, first_name, last_name, birth_date
FROM usr
WHERE id = 21;
Затем удалила:
DELETE FROM usr
WHERE AGE(birth_date) > INTERVAL '100 years';

SELECT id, first_name, last_name, birth_date
FROM usr
ORDER BY birth_date;

INSERT INTO usr (id, first_name, middle_name, last_name, e_mail, birth_date, payment)
VALUES (22, 'Алексей', 'Сергеевич', 'Андреев', 'alekseev.andreev@my.example.com',
        '1990-06-15 12:00:00', 50000);

SELECT id, first_name, last_name
FROM usr
WHERE id = 22;
Затем удаляю:
DELETE FROM usr
WHERE first_name LIKE 'А%' AND last_name LIKE 'А%';

SELECT id, first_name, last_name
FROM usr
ORDER BY first_name;

 INSERT INTO usr (id, first_name, middle_name, last_name, e_mail, birth_date, payment)
VALUES (23, 'Иван', 'Петрович', 'Иванов', 'ivan.ivanov@my.example.com',
        '1992-03-20 09:00:00', 160000);

SELECT id, first_name, last_name, payment
FROM usr
WHERE id = 23;

DELETE FROM usr
WHERE first_name = 'Иван' AND payment > 150000;

SELECT id, first_name, last_name, payment
FROM usr
ORDER BY first_name;
