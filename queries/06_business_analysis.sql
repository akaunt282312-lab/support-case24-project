SELECT
    cat.name AS category_name,
    COUNT(t.ticket_id) AS total_tickets,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM ticket_categories cat
LEFT JOIN tickets t ON cat.category_id = t.category_id
LEFT JOIN feedback f ON t.ticket_id = f.ticket_id
GROUP BY cat.category_id, cat.name
ORDER BY total_tickets DESC;

SELECT
    COALESCE(co.tier, 'Individual') AS client_tier,
    COUNT(t.ticket_id) AS ticket_count
FROM tickets t
LEFT JOIN companies co ON t.company_id = co.company_id
GROUP BY COALESCE(co.tier, 'Individual')
ORDER BY ticket_count DESC;