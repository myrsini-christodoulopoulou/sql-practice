CREATE TABLE clients (id INT PRIMARY KEY, name VARCHAR(50), city VARCHAR(30), email VARCHAR(60));
CREATE TABLE properties (id INT PRIMARY KEY, client_id INT, type VARCHAR(20), city VARCHAR(30), price INT, status VARCHAR(20));
CREATE TABLE tickets (id INT PRIMARY KEY, client_id INT, subject VARCHAR(80), status VARCHAR(20), created DATE);

INSERT INTO clients VALUES (1,'Παπαδόπουλος','Θεσσαλονίκη','p@mail.gr'),(2,'Νικολάου','Αθήνα',NULL),(3,'Γεωργίου','Θεσσαλονίκη','g@mail.gr'),(4,'Ιωάννου','Πάτρα','i@mail.gr');
INSERT INTO properties VALUES (1,1,'διαμέρισμα','Θεσσαλονίκη',95000,'διαθέσιμο'),(2,1,'γραφείο','Θεσσαλονίκη',150000,'πωλήθηκε'),(3,2,'μεζονέτα','Αθήνα',320000,'διαθέσιμο'),(4,3,'διαμέρισμα','Θεσσαλονίκη',78000,'διαθέσιμο'),(5,NULL,'οικόπεδο','Πάτρα',60000,'διαθέσιμο');
INSERT INTO tickets VALUES (1,1,'Δεν εμφανίζεται η αναφορά','ανοιχτό','2026-11-01'),(2,3,'Σφάλμα στην εισαγωγή ακινήτου','κλειστό','2026-11-03'),(3,1,'Αργή φόρτωση λίστας','ανοιχτό','2026-11-05'),(4,2,'Αλλαγή κωδικού','ανοιχτό','2026-11-08');

-- Exercise 1: clients from Thessaloniki
SELECT * FROM clients WHERE city = 'Θεσσαλονίκη';

-- Exercise 2: name and city from clients
SELECT name, city FROM clients;

-- Exercise 3: price from properties
SELECT price FROM properties;

-- Exercise 4: available properties in Thessaloniki under 100000
SELECT * FROM properties
WHERE city = 'Θεσσαλονίκη'
  AND status = 'διαθέσιμο'
  AND price < 100000;

-- Exercise 5: clients without email (NULL needs IS NULL, not = 'null')
SELECT * FROM clients
WHERE email IS NULL;

-- Exercise 6: clients whose name starts with Π (LIKE with % wildcard)
SELECT * FROM clients
WHERE name LIKE 'Π%';
-- LIKE without % = exact match; % = wildcard

-- Exercise 7: top 3 most expensive properties (ORDER BY ... DESC + LIMIT)
SELECT * FROM properties
ORDER BY price DESC
LIMIT 3;

-- Exercise 8: list of distinct cities (DISTINCT removes duplicates)
SELECT DISTINCT city FROM properties;

-- Exercise 9: tickets from most recent to oldest (ORDER BY date DESC, no LIMIT)
SELECT * FROM tickets
ORDER BY created DESC;

-- Exercise 10: how many properties (COUNT(*) counts rows, COUNT(col) skips NULLs)
SELECT COUNT(*) FROM properties;

-- Exercise 11: average price per property type (GROUP BY + AVG)
SELECT type, AVG(price) AS avg_price
FROM properties
GROUP BY type;

-- Exercise 12: how many tickets are open (COUNT(*) + WHERE)
SELECT COUNT(*) FROM tickets
WHERE status = 'ανοιχτό';

-- Exercise 13: number of properties per city (GROUP BY + COUNT)
SELECT city, COUNT(*) AS total
FROM properties
GROUP BY city;

-- Exercise 14: number of tickets per status (GROUP BY + COUNT)
SELECT status, COUNT(*) AS total
FROM tickets
GROUP BY status;

-- Exercise 15: clients with more than 1 ticket (GROUP BY + HAVING filters groups)
SELECT client_id, COUNT(*) AS total
FROM tickets
GROUP BY client_id
HAVING COUNT(*) > 1;

-- Exercise 16: clients (with name) who have more than 1 ticket (JOIN + GROUP BY + HAVING)
SELECT c.name, COUNT(*) AS total
FROM tickets t
JOIN clients c ON t.client_id = c.id
GROUP BY c.id, c.name
HAVING COUNT(*) > 1;

-- Exercise 17: properties with owner name (JOIN; INNER JOIN drops the property with no owner)
SELECT p.*, c.name
FROM properties p
JOIN clients c ON p.client_id = c.id;

-- Exercise 18: tickets with client name and city (JOIN)
SELECT t.*, c.name, c.city
FROM tickets t
JOIN clients c ON t.client_id = c.id;


