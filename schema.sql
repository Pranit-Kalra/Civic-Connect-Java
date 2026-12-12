CREATE DATABASE IF NOT EXISTS civicconnect;
USE civicconnect;

CREATE TABLE IF NOT EXISTS departments (
    id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    contact_number VARCHAR(30),
    office_address VARCHAR(255),
    description TEXT
);

CREATE TABLE IF NOT EXISTS categories (
    id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    priority VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS citizens (
    id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    address VARCHAR(255) NOT NULL,
    password VARCHAR(100) NOT NULL,
    registration_date DATETIME NOT NULL
);

CREATE TABLE IF NOT EXISTS resolvers (
    id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    password VARCHAR(100) NOT NULL,
    designation VARCHAR(100) NOT NULL,
    department_id VARCHAR(20),
    joining_date DATE NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE IF NOT EXISTS issues (
    id VARCHAR(20) PRIMARY KEY,
    citizen_id VARCHAR(20) NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    category_id VARCHAR(20) NOT NULL,
    area VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    landmark VARCHAR(200),
    evidence_photos TEXT,
    department_id VARCHAR(20),
    status VARCHAR(30) NOT NULL,
    created_at DATETIME NOT NULL,
    resolved_at DATETIME,
    FOREIGN KEY (citizen_id) REFERENCES citizens(id),
    FOREIGN KEY (category_id) REFERENCES categories(id),
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE IF NOT EXISTS assignments (
    id VARCHAR(20) PRIMARY KEY,
    issue_id VARCHAR(20) NOT NULL,
    employee_id VARCHAR(20) NOT NULL,
    assigned_at DATETIME NOT NULL,
    notes TEXT,
    completion_date DATETIME,
    FOREIGN KEY (issue_id) REFERENCES issues(id),
    FOREIGN KEY (employee_id) REFERENCES resolvers(id)
);

CREATE TABLE IF NOT EXISTS status_updates (
    id VARCHAR(20) PRIMARY KEY,
    issue_id VARCHAR(20) NOT NULL,
    updated_by_role VARCHAR(30) NOT NULL,
    updated_by_name VARCHAR(100) NOT NULL,
    from_status VARCHAR(30),
    to_status VARCHAR(30) NOT NULL,
    remarks TEXT,
    timestamp DATETIME NOT NULL,
    FOREIGN KEY (issue_id) REFERENCES issues(id)
);

CREATE TABLE IF NOT EXISTS feedbacks (
    id VARCHAR(20) PRIMARY KEY,
    issue_id VARCHAR(20) NOT NULL UNIQUE,
    citizen_id VARCHAR(20) NOT NULL,
    rating INT NOT NULL,
    comments TEXT,
    date DATETIME NOT NULL,
    FOREIGN KEY (issue_id) REFERENCES issues(id),
    FOREIGN KEY (citizen_id) REFERENCES citizens(id)
);
