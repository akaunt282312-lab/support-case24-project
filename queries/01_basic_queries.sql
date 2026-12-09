SELECT
    a.agent_id,
    a.full_name,
    a.role_level,
    d.name AS department_name,
    a.max_active_tickets,
    a.is_active
FROM agents a
JOIN departments d ON a.department_id = d.department_id
ORDER BY a.agent_id;


SELECT
    is_active,
    COUNT(*) AS customer_count
FROM customers
GROUP BY is_active
ORDER BY is_active DESC;


SELECT
    sla.company_tier,
    p.name AS priority_name,
    sla.first_response_target_min,
    sla.resolution_target_min
FROM service_level_agreements sla
JOIN priorities p ON sla.priority_id = p.priority_id
ORDER BY sla.company_tier, p.level_order;


SELECT
    d.name AS department_name,
    wh.day_of_week,
    wh.start_time,
    wh.end_time,
    wh.is_working_day
FROM working_hours wh
JOIN departments d ON wh.department_id = d.department_id
ORDER BY d.department_id, wh.day_of_week;


SELECT
    ticket_id,
    ticket_code,
    subject,
    status,
    channel,
    created_at
FROM tickets
ORDER BY ticket_id DESC
LIMIT 20;