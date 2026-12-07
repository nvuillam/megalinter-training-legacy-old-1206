SELECT
    r.reviewer,
    count(*) AS reviews
FROM reviews AS r INNER JOIN pull_requests AS p ON r.pull_id = p.id
WHERE p.created_at > current_date - 90
GROUP BY r.reviewer
ORDER BY reviews DESC
LIMIT 20;
