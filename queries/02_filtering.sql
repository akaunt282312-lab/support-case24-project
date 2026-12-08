SELECT DISTINCT status
FROM tickets
ORDER BY status;

SELECT ticket_id, ticket_code, subject, status, priority_id, channel, created_at
FROM tickets
WHERE status IN ('Open', 'Escalated')
  AND priority_id >= 3
  AND channel <> 'Phone'
ORDER BY created_at DESC
LIMIT 15;

SELECT ticket_code, subject, status, created_at
FROM tickets
WHERE created_at BETWEEN '2026-09-02 00:00:00' AND '2026-09-05 23:59:59'
ORDER BY created_at;

SELECT ticket_code, subject, status
FROM tickets
WHERE subject LIKE '%API%'
ORDER BY ticket_id;

SELECT ticket_code, customer_id, status, channel
FROM tickets
WHERE NOT status = 'Closed'
  AND (channel = 'Portal' OR channel = 'Chat')
ORDER BY ticket_id
LIMIT 20;