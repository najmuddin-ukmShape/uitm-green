-- MySQL 8.0+. Initial schema; existing tables are never dropped or replaced.
CREATE DATABASE IF NOT EXISTS uitm_green_campus
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE uitm_green_campus;

CREATE TABLE volunteers (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    student_id VARCHAR(10) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    program_code VARCHAR(9) NOT NULL,
    email VARCHAR(254) NOT NULL,
    contact_number VARCHAR(30) NOT NULL,
    tshirt_size ENUM('XS', 'S', 'M', 'L', 'XL', '2XL', '3XL') NOT NULL,
    registered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    CONSTRAINT uq_volunteers_student_id UNIQUE (student_id),
    CONSTRAINT uq_volunteers_email UNIQUE (email),
    INDEX idx_volunteers_registered_at (registered_at)
) ENGINE=InnoDB DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE admins (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    username VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    CONSTRAINT uq_admins_username UNIQUE (username)
) ENGINE=InnoDB DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
