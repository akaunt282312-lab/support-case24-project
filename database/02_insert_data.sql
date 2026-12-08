INSERT INTO departments (name, description, is_active) VALUES
('L1 Support', 'Бірінші деңгейдегі клиенттік қолдау', TRUE),
('L2 Technical', 'Екінші деңгейдегі техникалық мамандар', TRUE),
('Billing & Accounts', 'Төлем, шот және тариф мәселелері', TRUE),
('Infrastructure & Escalation', 'Күрделі ақаулар мен эскалация тобы', TRUE);

INSERT INTO working_hours (department_id, day_of_week, start_time, end_time, is_working_day) VALUES
(1, 1, '08:00:00', '20:00:00', TRUE),
(1, 2, '08:00:00', '20:00:00', TRUE),
(1, 3, '08:00:00', '20:00:00', TRUE),
(1, 4, '08:00:00', '20:00:00', TRUE),
(1, 5, '08:00:00', '20:00:00', TRUE),
(1, 6, '10:00:00', '18:00:00', TRUE),
(2, 1, '09:00:00', '19:00:00', TRUE),
(2, 2, '09:00:00', '19:00:00', TRUE),
(2, 3, '09:00:00', '19:00:00', TRUE),
(2, 4, '09:00:00', '19:00:00', TRUE),
(2, 5, '09:00:00', '19:00:00', TRUE),
(3, 1, '09:00:00', '18:00:00', TRUE),
(3, 2, '09:00:00', '18:00:00', TRUE),
(3, 3, '09:00:00', '18:00:00', TRUE),
(3, 4, '09:00:00', '18:00:00', TRUE),
(3, 5, '09:00:00', '18:00:00', TRUE),
(4, 1, '00:00:00', '23:59:59', TRUE),
(4, 2, '00:00:00', '23:59:59', TRUE),
(4, 3, '00:00:00', '23:59:59', TRUE),
(4, 4, '00:00:00', '23:59:59', TRUE),
(4, 5, '00:00:00', '23:59:59', TRUE),
(4, 6, '00:00:00', '23:59:59', TRUE),
(4, 7, '00:00:00', '23:59:59', TRUE);

INSERT INTO companies (name, industry, city, tier) VALUES
('Kaspi Retail Group', 'Retail', 'Almaty', 'Enterprise'),
('Astana FinTech Hub', 'FinTech', 'Astana', 'Enterprise'),
('Qazaq Logistics', 'Logistics', 'Shymkent', 'Business'),
('Alatau MedCenter', 'Healthcare', 'Almaty', 'Business'),
('Steppe Media', 'Media', 'Astana', 'Standard'),
('Korkem Commerce', 'E-Commerce', 'Karaganda', 'Business'),
('Saryarka Agro', 'Agriculture', 'Astana', 'Standard'),
('Turan Delivery', 'Delivery', 'Almaty', 'Business'),
('Nomad Cloud Systems', 'IT', 'Almaty', 'Enterprise'),
('Irtysh Industrial', 'Manufacturing', 'Pavlodar', 'Standard'),
('Zhetysu Travel', 'Tourism', 'Almaty', 'Standard'),
('Barys Energy', 'Energy', 'Aktau', 'Enterprise');

INSERT INTO customers (company_id, full_name, email, phone, is_active)
SELECT
    (g % 12) + 1,
    'Клиент ' || g,
    'client' || g || '@example.kz',
    '+7 701 ' || LPAD((1000000 + g * 37)::TEXT, 7, '0'),
    (g % 10 <> 0)
FROM generate_series(1, 120) AS g;

INSERT INTO agents (department_id, full_name, email, role_level, max_active_tickets, is_active) VALUES
(1, 'Айдар Нұрланов', 'aidar.n@support.kz', 'L1', 25, TRUE),
(1, 'Мадина Серікқызы', 'madina.s@support.kz', 'L1', 25, TRUE),
(1, 'Данияр Төлеген', 'daniyar.t@support.kz', 'L1', 20, TRUE),
(1, 'Аружан Қасымова', 'aruzhan.k@support.kz', 'L1', 20, TRUE),
(2, 'Ержан Болатов', 'erzhan.b@support.kz', 'L2', 18, TRUE),
(2, 'Динара Оспанова', 'dinara.o@support.kz', 'L2', 18, TRUE),
(2, 'Темірлан Әлиев', 'temirlan.a@support.kz', 'L2', 15, TRUE),
(3, 'Гүлнар Мұқанова', 'gulnar.m@support.kz', 'L2', 20, TRUE),
(3, 'Санжар Жұмабаев', 'sanzhar.j@support.kz', 'L1', 20, TRUE),
(4, 'Нұрсұлтан Сағындық', 'nursultan.s@support.kz', 'L3', 12, TRUE),
(4, 'Әсел Қалиева', 'asel.k@support.kz', 'Lead', 10, TRUE);

INSERT INTO ticket_categories (name, description) VALUES
('Account & Login', 'Аккаунтқа кіру, пароль және рұқсаттар'),
('Billing & Invoices', 'Шот-фактура, төлем және қайтарым'),
('Bug / System Error', 'Жүйелік қателер мен ақаулар'),
('API & Integration', 'API кілттері және сыртқы интеграция'),
('Performance & Slowness', 'Жүйенің баяу істеуі және таймауттар'),
('Feature Request', 'Жаңа функция бойынша өтінім');

INSERT INTO priorities (name, level_order) VALUES
('Low', 1),
('Medium', 2),
('High', 3),
('Critical', 4);

INSERT INTO service_level_agreements (name, priority_id, company_tier, first_response_target_min, resolution_target_min) VALUES
('SLA Low Standard', 1, 'Standard', 240, 1440),
('SLA Medium Standard', 2, 'Standard', 120, 720),
('SLA High Standard', 3, 'Standard', 60, 360),
('SLA Critical Standard', 4, 'Standard', 30, 180),
('SLA Low Business', 1, 'Business', 120, 960),
('SLA Medium Business', 2, 'Business', 60, 480),
('SLA High Business', 3, 'Business', 30, 240),
('SLA Critical Business', 4, 'Business', 15, 120),
('SLA Low Enterprise', 1, 'Enterprise', 60, 480),
('SLA Medium Enterprise', 2, 'Enterprise', 30, 240),
('SLA High Enterprise', 3, 'Enterprise', 15, 120),
('SLA Critical Enterprise', 4, 'Enterprise', 10, 60);

INSERT INTO tickets (
    ticket_code, customer_id, company_id, category_id, priority_id, sla_id,
    subject, description, channel, status,
    created_at, first_response_at, resolved_at, closed_at
)
SELECT
    'TCK-' || LPAD(g::TEXT, 5, '0'),
    c.customer_id,
    c.company_id,
    ((g - 1) % 6) + 1,
    ((g - 1) % 4) + 1,
    CASE
        WHEN co.tier = 'Enterprise' THEN 8 + (((g - 1) % 4) + 1)
        WHEN co.tier = 'Business' THEN 4 + (((g - 1) % 4) + 1)
        ELSE (((g - 1) % 4) + 1)
    END,
    CASE ((g - 1) % 6) + 1
        WHEN 1 THEN 'Аккаунтқа кіру қатесі #' || g
        WHEN 2 THEN 'Шот-фактура мен төлем сұрағы #' || g
        WHEN 3 THEN 'Жүйеде қате коды шықты #' || g
        WHEN 4 THEN 'API интеграциясы үзілді #' || g
        WHEN 5 THEN 'Портал баяу жұмыс істеп тұр #' || g
        ELSE 'Жаңа мүмкіндік қосу өтінімі #' || g
    END,
    'Тикет №' || g || ' бойынша клиенттен түскен техникалық қолдау өтінімі.',
    CASE (g % 4)
        WHEN 0 THEN 'Phone'
        WHEN 1 THEN 'Portal'
        WHEN 2 THEN 'Email'
        ELSE 'Chat'
    END,
    CASE (g % 6)
        WHEN 0 THEN 'Closed'
        WHEN 1 THEN 'Resolved'
        WHEN 2 THEN 'In Progress'
        WHEN 3 THEN 'Pending'
        WHEN 4 THEN 'Escalated'
        ELSE 'Open'
    END,
    TIMESTAMP '2026-09-01 09:00:00' + (g || ' hours')::INTERVAL,
    CASE WHEN (g % 6) <> 5 THEN TIMESTAMP '2026-09-01 09:00:00' + (g || ' hours')::INTERVAL + INTERVAL '18 minutes' ELSE NULL END,
    CASE WHEN (g % 6) IN (0, 1) THEN TIMESTAMP '2026-09-01 09:00:00' + (g || ' hours')::INTERVAL + INTERVAL '4 hours' ELSE NULL END,
    CASE WHEN (g % 6) = 0 THEN TIMESTAMP '2026-09-01 09:00:00' + (g || ' hours')::INTERVAL + INTERVAL '6 hours' ELSE NULL END
FROM generate_series(1, 320) AS g
JOIN customers c ON c.customer_id = ((g - 1) % 120) + 1
LEFT JOIN companies co ON co.company_id = c.company_id;

INSERT INTO ticket_assignments (ticket_id, agent_id, assigned_by_agent_id, assigned_at, unassigned_at, is_current)
SELECT
    t.ticket_id,
    ((t.ticket_id - 1) % 11) + 1,
    11,
    t.created_at + INTERVAL '5 minutes',
    CASE WHEN t.status IN ('Resolved', 'Closed') THEN t.resolved_at ELSE NULL END,
    CASE WHEN t.status IN ('Resolved', 'Closed') THEN FALSE ELSE TRUE END
FROM tickets t;

INSERT INTO ticket_messages (ticket_id, sender_type, sender_customer_id, sender_agent_id, message_body, is_internal, sent_at)
SELECT
    t.ticket_id,
    'Customer',
    t.customer_id,
    NULL,
    'Сәлеметсіз бе, мәселені қарап беруіңізді сұраймын (' || t.ticket_code || ').',
    FALSE,
    t.created_at
FROM tickets t;

INSERT INTO ticket_messages (ticket_id, sender_type, sender_customer_id, sender_agent_id, message_body, is_internal, sent_at)
SELECT
    t.ticket_id,
    'Agent',
    NULL,
    ((t.ticket_id - 1) % 11) + 1,
    'Сәлеметсіз бе, өтінім қабылданды, тексеріп жатырмыз.',
    FALSE,
    t.created_at + INTERVAL '18 minutes'
FROM tickets t
WHERE (t.ticket_id % 6) <> 5;

INSERT INTO ticket_status_history (ticket_id, old_status, new_status, changed_by_agent_id, reason, changed_at)
SELECT
    t.ticket_id,
    'Open',
    t.status,
    ((t.ticket_id - 1) % 11) + 1,
    'Статус жаңартылды',
    t.created_at + INTERVAL '25 minutes'
FROM tickets t
WHERE t.status <> 'Open';

INSERT INTO escalation_history (ticket_id, from_agent_id, to_agent_id, from_department_id, to_department_id, reason, escalated_at, resolved_at)
SELECT
    t.ticket_id,
    1,
    10,
    1,
    4,
    'L3 техникалық маманның тексеруі қажет',
    t.created_at + INTERVAL '40 minutes',
    CASE WHEN t.status IN ('Resolved', 'Closed') THEN t.resolved_at ELSE NULL END
FROM tickets t
WHERE t.status = 'Escalated' OR (t.ticket_id % 15 = 0);

INSERT INTO ticket_resolutions (ticket_id, resolved_by_agent_id, resolution_summary, root_cause, sla_met, resolved_at)
SELECT
    t.ticket_id,
    ((t.ticket_id - 1) % 11) + 1,
    'Ақау жойылды, қызмет қалыпты жұмыс істеп тұр.',
    CASE ((t.ticket_id - 1) % 4)
        WHEN 0 THEN 'Configuration'
        WHEN 1 THEN 'User Error'
        WHEN 2 THEN 'Software Bug'
        ELSE 'Network / API'
    END,
    (t.ticket_id % 5 <> 0),
    t.resolved_at
FROM tickets t
WHERE t.status IN ('Resolved', 'Closed') AND t.resolved_at IS NOT NULL;

INSERT INTO feedback (ticket_id, customer_id, rating, comment, submitted_at)
SELECT
    t.ticket_id,
    t.customer_id,
    CASE (t.ticket_id % 5)
        WHEN 0 THEN 3
        WHEN 1 THEN 5
        WHEN 2 THEN 4
        WHEN 3 THEN 5
        ELSE 4
    END,
    'Қолдау қызметінің жұмысына баға.',
    t.resolved_at + INTERVAL '1 hour'
FROM tickets t
WHERE t.status IN ('Resolved', 'Closed') AND t.resolved_at IS NOT NULL AND (t.ticket_id % 2 = 0);