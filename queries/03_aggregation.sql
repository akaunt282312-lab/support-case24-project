SELECT
    COUNT(*) AS total_tickets,
    MIN(created_at) AS earliest_ticket_at,
    MAX(created_at) AS latest_ticket_at
FROM tickets;

SELECT
    COUNT(*) AS feedback_count,
    ROUND(AVG(rating), 2) AS avg_rating,
    MIN(rating) AS min_rating,
    MAX(rating) AS max_rating
FROM feedback;

SELECT
    status,
    COUNT(*) AS ticket_count
FROM tickets
GROUP BY status
ORDER BY ticket_count DESC;

SELECT
    channel,
    COUNT(*) AS channel_tickets
FROM tickets
WHERE created_at >= '2026-09-01 00:00:00'
GROUP BY channel
HAVING COUNT(*) > 15
ORDER BY channel_tickets DESC;

SELECT
    category_id,
    COUNT(*) AS total_in_category
FROM tickets
WHERE status <> 'Closed'
GROUP BY category_id
HAVING COUNT(*) > 25
ORDER BY total_in_category DESC;