-- ============================================================
-- STUDENT HUB - GROUP 13
-- MySQL database schema based on Phase 4, Section 4.5.2
-- Requirements: MySQL 8.0.16+ (for CHECK constraint enforcement)
-- ============================================================

CREATE DATABASE IF NOT EXISTS student_hub
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE student_hub;

-- 1. Students
CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    course VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- 2. Resources
CREATE TABLE IF NOT EXISTS resources (
    resource_id INT AUTO_INCREMENT PRIMARY KEY,
    resource_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    availability VARCHAR(20) NOT NULL DEFAULT 'Available',
    CONSTRAINT chk_resources_availability
        CHECK (availability IN ('Available', 'Unavailable'))
) ENGINE=InnoDB;

-- 3. Study Groups
CREATE TABLE IF NOT EXISTS study_groups (
    group_id INT AUTO_INCREMENT PRIMARY KEY,
    group_name VARCHAR(100) NOT NULL,
    subject VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    meeting_details VARCHAR(150)
) ENGINE=InnoDB;

-- 4. User Accounts
-- student_id is nullable for staff/coordinator/administrator accounts.
CREATE TABLE IF NOT EXISTS user_accounts (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(30) NOT NULL,
    CONSTRAINT uq_user_accounts_student UNIQUE (student_id),
    CONSTRAINT fk_user_accounts_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT chk_user_accounts_role
        CHECK (role IN ('Student', 'Coordinator', 'Administrator'))
) ENGINE=InnoDB;

-- 5. Accommodation
CREATE TABLE IF NOT EXISTS accommodation (
    accommodation_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(150) NOT NULL,
    description VARCHAR(255),
    contact_details VARCHAR(100),
    availability VARCHAR(20) NOT NULL,
    CONSTRAINT chk_accommodation_availability
        CHECK (availability IN ('Available', 'Unavailable'))
) ENGINE=InnoDB;

-- 6. Library Books
CREATE TABLE IF NOT EXISTS library_books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(100) NOT NULL,
    availability VARCHAR(20) NOT NULL,
    CONSTRAINT chk_library_books_availability
        CHECK (availability IN ('Available', 'Borrowed'))
) ENGINE=InnoDB;

-- 7. WIL Opportunities
CREATE TABLE IF NOT EXISTS wil_opportunities (
    opportunity_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    organisation VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    application_deadline DATE NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT chk_wil_opportunities_status
        CHECK (status IN ('Open', 'Closed'))
) ENGINE=InnoDB;

-- 8. Tutors
CREATE TABLE IF NOT EXISTS tutors (
    tutor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    subject VARCHAR(100) NOT NULL,
    contact_details VARCHAR(100),
    availability VARCHAR(20) NOT NULL,
    CONSTRAINT chk_tutors_availability
        CHECK (availability IN ('Available', 'Unavailable'))
) ENGINE=InnoDB;

-- 9. Issues
CREATE TABLE IF NOT EXISTS issues (
    issue_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    resource_id INT NULL,
    description VARCHAR(255) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Open',
    date_reported TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_issues_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_issues_resource
        FOREIGN KEY (resource_id) REFERENCES resources(resource_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT chk_issues_status
        CHECK (status IN ('Open', 'In Progress', 'Resolved'))
) ENGINE=InnoDB;

-- 10. Study Group Members
CREATE TABLE IF NOT EXISTS study_group_members (
    membership_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    group_id INT NOT NULL,
    date_joined DATE NOT NULL,
    CONSTRAINT fk_study_group_members_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_study_group_members_group
        FOREIGN KEY (group_id) REFERENCES study_groups(group_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT uq_study_group_members_student_group
        UNIQUE (student_id, group_id)
) ENGINE=InnoDB;

-- 11. BSM Service Reports
CREATE TABLE IF NOT EXISTS bsm_service_reports (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    service_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    description VARCHAR(255) NOT NULL,
    status VARCHAR(20) NOT NULL,
    date_reported TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_bsm_service_reports_user
        FOREIGN KEY (user_id) REFERENCES user_accounts(user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_bsm_service_reports_status
        CHECK (status IN ('Open', 'In Progress', 'Resolved'))
) ENGINE=InnoDB;

-- 12. BSM Service Updates
CREATE TABLE IF NOT EXISTS bsm_service_updates (
    update_id INT AUTO_INCREMENT PRIMARY KEY,
    report_id INT NOT NULL,
    user_id INT NOT NULL,
    update_description VARCHAR(255) NOT NULL,
    update_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_bsm_service_updates_report
        FOREIGN KEY (report_id) REFERENCES bsm_service_reports(report_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_bsm_service_updates_user
        FOREIGN KEY (user_id) REFERENCES user_accounts(user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Optional verification: list the 12 created tables.
SHOW TABLES;
