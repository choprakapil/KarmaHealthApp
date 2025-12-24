
CREATE TYPE user_role AS ENUM ('FITNESS_USER', 'PATIENT', 'DOCTOR', 'ADMIN', 'SUPER_ADMIN');

CREATE TABLE users (
    id UUID PRIMARY KEY,
    firebase_uid VARCHAR(255) UNIQUE,
    role user_role,
    phone VARCHAR(20),
    email VARCHAR(255)
);

CREATE TABLE doctor_profiles (
    user_id UUID REFERENCES users(id),
    license_number VARCHAR(255),
    specialization VARCHAR(255)
);

CREATE TABLE medical_records (
    id UUID PRIMARY KEY,
    patient_id UUID REFERENCES users(id),
    doctor_id UUID REFERENCES users(id),
    pdf_url VARCHAR(255),
    notes TEXT,
    date DATE
);

CREATE TABLE diet_charts (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    title VARCHAR(255),
    content_json JSON
);

CREATE TABLE orders (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    medicine_name VARCHAR(255),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- New table for logging user sign-ins
CREATE TABLE user_logins (
    log_id SERIAL PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    login_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT
);

