CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE working_hours (
    working_hours_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    day_of_week SMALLINT NOT NULL CHECK (day_of_week BETWEEN 1 AND 7),
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    is_working_day BOOLEAN NOT NULL DEFAULT TRUE,
    CHECK (end_time > start_time),
    UNIQUE (department_id, day_of_week)
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    industry VARCHAR(100),
    city VARCHAR(80) NOT NULL DEFAULT 'Almaty',
    tier VARCHAR(20) NOT NULL DEFAULT 'Standard' CHECK (tier IN ('Standard', 'Business', 'Enterprise')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(30),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE agents (
    agent_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    role_level VARCHAR(20) NOT NULL DEFAULT 'L1' CHECK (role_level IN ('L1', 'L2', 'L3', 'Lead')),
    max_active_tickets INTEGER NOT NULL DEFAULT 20 CHECK (max_active_tickets > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE ticket_categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE priorities (
    priority_id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL UNIQUE,
    level_order SMALLINT NOT NULL UNIQUE CHECK (level_order > 0)
);

CREATE TABLE service_level_agreements (
    sla_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    priority_id INTEGER NOT NULL REFERENCES priorities(priority_id),
    company_tier VARCHAR(20) NOT NULL DEFAULT 'Standard' CHECK (company_tier IN ('Standard', 'Business', 'Enterprise')),
    first_response_target_min INTEGER NOT NULL CHECK (first_response_target_min > 0),
    resolution_target_min INTEGER NOT NULL CHECK (resolution_target_min >= first_response_target_min),
    UNIQUE (priority_id, company_tier)
);

CREATE TABLE tickets (
    ticket_id SERIAL PRIMARY KEY,
    ticket_code VARCHAR(30) NOT NULL UNIQUE,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    company_id INTEGER REFERENCES companies(company_id),
    category_id INTEGER NOT NULL REFERENCES ticket_categories(category_id),
    priority_id INTEGER NOT NULL REFERENCES priorities(priority_id),
    sla_id INTEGER REFERENCES service_level_agreements(sla_id),
    subject VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    channel VARCHAR(20) NOT NULL DEFAULT 'Portal' CHECK (channel IN ('Portal', 'Email', 'Phone', 'Chat')),
    status VARCHAR(20) NOT NULL DEFAULT 'Open' CHECK (status IN ('Open', 'In Progress', 'Pending', 'Escalated', 'Resolved', 'Closed')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    first_response_at TIMESTAMP,
    resolved_at TIMESTAMP,
    closed_at TIMESTAMP,
    CHECK (first_response_at IS NULL OR first_response_at >= created_at),
    CHECK (resolved_at IS NULL OR resolved_at >= created_at),
    CHECK (closed_at IS NULL OR closed_at >= created_at)
);

CREATE TABLE ticket_assignments (
    assignment_id SERIAL PRIMARY KEY,
    ticket_id INTEGER NOT NULL REFERENCES tickets(ticket_id),
    agent_id INTEGER NOT NULL REFERENCES agents(agent_id),
    assigned_by_agent_id INTEGER REFERENCES agents(agent_id),
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    unassigned_at TIMESTAMP,
    is_current BOOLEAN NOT NULL DEFAULT TRUE,
    CHECK (unassigned_at IS NULL OR unassigned_at >= assigned_at)
);

CREATE TABLE ticket_messages (
    message_id SERIAL PRIMARY KEY,
    ticket_id INTEGER NOT NULL REFERENCES tickets(ticket_id),
    sender_type VARCHAR(20) NOT NULL CHECK (sender_type IN ('Customer', 'Agent', 'System')),
    sender_customer_id INTEGER REFERENCES customers(customer_id),
    sender_agent_id INTEGER REFERENCES agents(agent_id),
    message_body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    sent_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ticket_status_history (
    history_id SERIAL PRIMARY KEY,
    ticket_id INTEGER NOT NULL REFERENCES tickets(ticket_id),
    old_status VARCHAR(20) CHECK (old_status IN ('Open', 'In Progress', 'Pending', 'Escalated', 'Resolved', 'Closed')),
    new_status VARCHAR(20) NOT NULL CHECK (new_status IN ('Open', 'In Progress', 'Pending', 'Escalated', 'Resolved', 'Closed')),
    changed_by_agent_id INTEGER REFERENCES agents(agent_id),
    reason VARCHAR(255),
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE escalation_history (
    escalation_id SERIAL PRIMARY KEY,
    ticket_id INTEGER NOT NULL REFERENCES tickets(ticket_id),
    from_agent_id INTEGER REFERENCES agents(agent_id),
    to_agent_id INTEGER NOT NULL REFERENCES agents(agent_id),
    from_department_id INTEGER REFERENCES departments(department_id),
    to_department_id INTEGER NOT NULL REFERENCES departments(department_id),
    reason TEXT NOT NULL,
    escalated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP,
    CHECK (resolved_at IS NULL OR resolved_at >= escalated_at)
);

CREATE TABLE ticket_resolutions (
    resolution_id SERIAL PRIMARY KEY,
    ticket_id INTEGER NOT NULL UNIQUE REFERENCES tickets(ticket_id),
    resolved_by_agent_id INTEGER NOT NULL REFERENCES agents(agent_id),
    resolution_summary TEXT NOT NULL,
    root_cause VARCHAR(150),
    sla_met BOOLEAN NOT NULL DEFAULT TRUE,
    resolved_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE feedback (
    feedback_id SERIAL PRIMARY KEY,
    ticket_id INTEGER NOT NULL UNIQUE REFERENCES tickets(ticket_id),
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    rating SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    submitted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);