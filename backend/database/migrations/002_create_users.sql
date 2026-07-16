CREATE EXTENSION IF NOT EXISTS "pgcrypto";

CREATE TABLE users (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    firebase_uid VARCHAR(150) UNIQUE NOT NULL,

    church_id UUID REFERENCES churches(id)
    ON DELETE SET NULL,

    full_name VARCHAR(200) NOT NULL,

    phone VARCHAR(30),

    email VARCHAR(150),

    photo_url TEXT,

    gender VARCHAR(20)
        CHECK(gender IN ('male','female')),

    role VARCHAR(30) NOT NULL
        CHECK(
            role IN (

                'super_admin',

                'staff_tech',

                'staff_marketing',

                'pastor',

                'treasurer',

                'deacon',

                'donor'

            )
        ),

    is_active BOOLEAN DEFAULT TRUE,

    last_login TIMESTAMP,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_users_firebase
ON users(firebase_uid);

CREATE INDEX idx_users_church
ON users(church_id);

CREATE INDEX idx_users_role
ON users(role);

CREATE INDEX idx_users_active
ON users(is_active);