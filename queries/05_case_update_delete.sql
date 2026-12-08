SELECT
    feedback_id,
    ticket_id,
    rating,
    CASE
        WHEN rating >= 5 THEN 'Өте жақсы'
        WHEN rating = 4 THEN 'Жақсы'
        WHEN rating = 3 THEN 'Орташа'
        ELSE 'Нашар'
    END AS rating_segment
FROM feedback
ORDER BY feedback_id
LIMIT 15;

SELECT
    ticket_code,
    status,
    CASE
        WHEN status IN ('Resolved', 'Closed') THEN 'Аяқталған'
        WHEN status = 'Escalated' THEN 'Шұғыл эскалация'
        ELSE 'Орындалу үстінде'
    END AS work_stage
FROM tickets
ORDER BY ticket_id
LIMIT 15;

UPDATE tickets
SET status = 'In Progress'
WHERE ticket_code = 'TCK-00001';

UPDATE agents
SET max_active_tickets = max_active_tickets + 5
WHERE agent_id = 1;

INSERT INTO ticket_categories (name, description)
VALUES ('Temp Test Category', 'Уақытша категория');

DELETE FROM ticket_categories
WHERE name = 'Temp Test Category';

ALTER TABLE tickets
ADD COLUMN internal_note VARCHAR(255);

ALTER TABLE tickets
ALTER COLUMN internal_note TYPE VARCHAR(500);

CREATE TABLE temp_check_log (
    log_id SERIAL PRIMARY KEY,
    note TEXT
);

DROP TABLE temp_check_log;