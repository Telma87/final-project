-- Checking the database and its tables
USE beyond_disney;

SHOW TABLES;

-- Validating foreign key relationships
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'beyond_disney'
AND REFERENCED_TABLE_NAME IS NOT NULL;

USE beyond_disney;

SELECT *
FROM films
LIMIT 10;

-- Checking artistic recognition by award organisation
SELECT
    award_organisation,
    COUNT(*) AS nominations,
    SUM(winner) AS wins,
    COUNT(DISTINCT f.film_id) AS recognised_films
FROM nominations n
JOIN films f
    ON n.film_id = f.film_id
GROUP BY award_organisation;