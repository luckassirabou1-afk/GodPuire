CREATE EXTENSION IF NOT EXISTS "pgcrypto";

CREATE TYPE church_status AS ENUM (
    'active',
    'inactive',
    'suspended'
);

CREATE TABLE churches (

    id UUID PRIMARY KEY
    DEFAULT gen_random_uuid(),

    name VARCHAR(200) NOT NULL,

    short_name VARCHAR(80),

    registration_number VARCHAR(100),

    phone VARCHAR(30),

    email VARCHAR(150),

    country VARCHAR(100)
    DEFAULT 'Burkina Faso',

    city VARCHAR(100),

    sector VARCHAR(100),

    address TEXT,

    logo_url TEXT,

    description TEXT,

    status church_status
    DEFAULT 'active',

    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP

);

CREATE UNIQUE INDEX idx_church_name_unique
ON churches (LOWER(TRIM(name)));

CREATE INDEX idx_church_status
ON churches(status); 