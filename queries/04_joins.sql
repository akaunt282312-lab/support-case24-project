SELECT
    t.ticket_code,
    t.subject,
    t.status,
    c.full_name AS customer_name,
    cat.name AS category_name
FROM tickets t
INNER JOIN customers c ON t.customer_id = c.customer_id
INNER JOIN ticket_categories cat ON t.category_id = cat.category_id
ORDER BY t.ticket_id
LIMIT 15;

SELECT
    t.ticket_code,
    c.full_name AS customer_name,
    co.name AS company_name,
    co.tier AS company_tier,
    p.name AS priority_name
FROM tickets t
INNER JOIN customers c ON t.customer_id = c.customer_id
LEFT JOIN companies co ON t.company_id = co.company_id
INNER JOIN priorities p ON t.priority_id = p.priority_id
ORDER BY p.level_order DESC, t.ticket_id
LIMIT 15;

SELECT
    t.ticket_code,
    t.status,
    a.full_name AS agent_name,
    a.role_level,
    d.name AS department_name
FROM tickets t
INNER JOIN ticket_assignments ta ON t.ticket_id = ta.ticket_id AND ta.is_current = TRUE
INNER JOIN agents a ON ta.agent_id = a.agent_id
INNER JOIN departments d ON a.department_id = d.department_id
ORDER BY t.ticket_id
LIMIT 15;

SELECT
    a.full_name AS agent_name,
    a.role_level,
    COUNT(ta.assignment_id) AS assigned_count
FROM agents a
LEFT JOIN ticket_assignments ta ON a.agent_id = ta.agent_id
GROUP BY a.agent_id, a.full_name, a.role_level
ORDER BY assigned_count DESC;

SELECT
    t.category_id,
    COUNT(t.ticket_id) AS ticket_count,
    cat.name AS category_name
FROM tickets t
RIGHT JOIN ticket_categories cat ON t.category_id = cat.category_id
GROUP BY t.category_id, cat.name
ORDER BY ticket_count DESC;

SELECT
    c.full_name AS customer_name,
    f.rating,
    f.ticket_id
FROM customers c
FULL OUTER JOIN feedback f ON c.customer_id = f.customer_id
LIMIT 15;