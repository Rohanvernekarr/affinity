SELECT COUNT(*) AS tiger_count
FROM taxonomy
WHERE species LIKE '%Panthera tigris%';


SELECT ncbi_id
FROM taxonomy
WHERE species = 'Panthera tigris sumatrae';