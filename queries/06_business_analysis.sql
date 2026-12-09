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


SELECT
    sla_met,
    COUNT(*) AS resolved_tickets,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS share_percent
FROM ticket_resolutions
GROUP BY sla_met
ORDER BY sla_met DESC;


SELECT
    a.full_name AS agent_name,
    a.role_level,
    a.max_active_tickets,
    COUNT(ta.assignment_id) FILTER (WHERE ta.is_current = TRUE) AS current_active_tickets
FROM agents a
LEFT JOIN ticket_assignments ta ON a.agent_id = ta.agent_id
GROUP BY a.agent_id, a.full_name, a.role_level, a.max_active_tickets
ORDER BY current_active_tickets DESC, a.agent_id;


SELECT
    COALESCE(r.root_cause, 'Not Specified') AS root_cause,
    COUNT(r.resolution_id) AS resolved_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM ticket_resolutions r
LEFT JOIN feedback f ON r.ticket_id = f.ticket_id
GROUP BY COALESCE(r.root_cause, 'Not Specified')
ORDER BY resolved_count DESC;