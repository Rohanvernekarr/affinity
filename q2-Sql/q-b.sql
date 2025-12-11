SELECT column_name, GROUP_CONCAT(table_name) AS tables
FROM information_schema.columns
WHERE table_schema = 'rfam'
GROUP BY column_name
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC;
