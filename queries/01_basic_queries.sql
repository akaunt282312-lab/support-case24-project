SELECT * FROM departments;
SELECT * FROM ticket_categories;
SELECT * FROM priorities;
SELECT * FROM agents ORDER BY agent_id;
SELECT ticket_id, ticket_code, subject, status, channel, created_at
FROM tickets
ORDER BY ticket_id
LIMIT 20;