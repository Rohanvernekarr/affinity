WITH family_max_length AS (
    SELECT f.rfam_acc, f.description AS family_name, MAX(r.length) AS max_length
    FROM family f
    JOIN full_region fr ON f.rfam_acc = fr.rfam_acc
    JOIN rfamseq r ON fr.rfamseq_acc = r.rfamseq_acc
    GROUP BY f.rfam_acc, f.description
    HAVING MAX(r.length) > 1000000
)
SELECT *
FROM family_max_length
ORDER BY max_length DESC
LIMIT 15 OFFSET 120;
