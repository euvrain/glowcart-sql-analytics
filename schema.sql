-- Glowcart schema (works in SQLite and PostgreSQL)

CREATE TABLE users (
    user_id              INTEGER PRIMARY KEY,
    signup_date          TIMESTAMP NOT NULL,
    country              TEXT,
    acquisition_channel  TEXT NOT NULL,
    is_test_account      INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE products (
    product_id    INTEGER PRIMARY KEY,
    product_name  TEXT NOT NULL,
    category      TEXT NOT NULL,
    price         NUMERIC(10,2) NOT NULL,
    cost          NUMERIC(10,2) NOT NULL
);

CREATE TABLE sessions (
    session_id      INTEGER PRIMARY KEY,
    user_id         INTEGER NOT NULL REFERENCES users(user_id),
    session_start   TIMESTAMP NOT NULL,
    device          TEXT NOT NULL,
    traffic_source  TEXT NOT NULL
);

CREATE TABLE events (
    event_id    INTEGER PRIMARY KEY,
    session_id  INTEGER NOT NULL REFERENCES sessions(session_id),
    user_id     INTEGER NOT NULL REFERENCES users(user_id),
    event_type  TEXT NOT NULL,
    product_id  INTEGER REFERENCES products(product_id),
    event_time  TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id       INTEGER PRIMARY KEY,
    user_id        INTEGER NOT NULL REFERENCES users(user_id),
    order_date     TIMESTAMP NOT NULL,
    status         TEXT NOT NULL,
    discount_code  TEXT
);

CREATE TABLE order_items (
    order_id    INTEGER NOT NULL REFERENCES orders(order_id),
    product_id  INTEGER NOT NULL REFERENCES products(product_id),
    quantity    INTEGER NOT NULL,
    unit_price  NUMERIC(10,2) NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE experiment_assignments (
    user_id          INTEGER NOT NULL REFERENCES users(user_id),
    experiment_name  TEXT NOT NULL,
    variant          TEXT NOT NULL,
    assigned_at      TIMESTAMP NOT NULL,
    PRIMARY KEY (user_id, experiment_name)
);

CREATE INDEX idx_events_session ON events(session_id);
CREATE INDEX idx_events_user ON events(user_id);
CREATE INDEX idx_sessions_user ON sessions(user_id);
CREATE INDEX idx_orders_user ON orders(user_id);
