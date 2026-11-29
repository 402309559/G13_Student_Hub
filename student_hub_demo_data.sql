-- ============================================================
-- STUDENT HUB - GROUP 13: FICTIONAL DEMONSTRATION DATA
-- Safe to run more than once: each sample row is checked first.
-- This script adds catalogue data only; it does not alter users,
-- passwords, existing student records, or the database structure.
-- ============================================================

USE student_hub;
START TRANSACTION;

-- 1. Campus resources
INSERT INTO resources (resource_name, location, availability)
SELECT 'Computer Laboratory', 'Block A - Level 2', 'Available'
WHERE NOT EXISTS (SELECT 1 FROM resources WHERE resource_name='Computer Laboratory' AND location='Block A - Level 2');

INSERT INTO resources (resource_name, location, availability)
SELECT 'Quiet Study Hall', 'Library Building - Level 1', 'Available'
WHERE NOT EXISTS (SELECT 1 FROM resources WHERE resource_name='Quiet Study Hall' AND location='Library Building - Level 1');

INSERT INTO resources (resource_name, location, availability)
SELECT 'Multimedia Lecture Room', 'Block B - Room 204', 'Unavailable'
WHERE NOT EXISTS (SELECT 1 FROM resources WHERE resource_name='Multimedia Lecture Room' AND location='Block B - Room 204');

INSERT INTO resources (resource_name, location, availability)
SELECT 'Student Wi-Fi Hub', 'Student Centre', 'Available'
WHERE NOT EXISTS (SELECT 1 FROM resources WHERE resource_name='Student Wi-Fi Hub' AND location='Student Centre');

-- 2. Library books
INSERT INTO library_books (title, author, category, availability)
SELECT 'Database System Concepts', 'Abraham Silberschatz, Henry Korth and S. Sudarshan', 'Information Technology', 'Available'
WHERE NOT EXISTS (SELECT 1 FROM library_books WHERE title='Database System Concepts' AND author='Abraham Silberschatz, Henry Korth and S. Sudarshan');

INSERT INTO library_books (title, author, category, availability)
SELECT 'Clean Code', 'Robert C. Martin', 'Software Development', 'Borrowed'
WHERE NOT EXISTS (SELECT 1 FROM library_books WHERE title='Clean Code' AND author='Robert C. Martin');

INSERT INTO library_books (title, author, category, availability)
SELECT 'Introduction to Algorithms', 'Thomas H. Cormen, Charles E. Leiserson, Ronald L. Rivest and Clifford Stein', 'Computer Science', 'Available'
WHERE NOT EXISTS (SELECT 1 FROM library_books WHERE title='Introduction to Algorithms' AND author='Thomas H. Cormen, Charles E. Leiserson, Ronald L. Rivest and Clifford Stein');

INSERT INTO library_books (title, author, category, availability)
SELECT 'Business Model Generation', 'Alexander Osterwalder and Yves Pigneur', 'Business Management', 'Available'
WHERE NOT EXISTS (SELECT 1 FROM library_books WHERE title='Business Model Generation' AND author='Alexander Osterwalder and Yves Pigneur');

INSERT INTO library_books (title, author, category, availability)
SELECT 'Marketing Management', 'Philip Kotler and Kevin Lane Keller', 'Marketing', 'Borrowed'
WHERE NOT EXISTS (SELECT 1 FROM library_books WHERE title='Marketing Management' AND author='Philip Kotler and Kevin Lane Keller');

-- 3. Accommodation (all contacts and listings are fictional examples)
INSERT INTO accommodation (name, location, description, contact_details, availability)
SELECT 'Campus View Student Residence (Demo)', 'Near Main Campus', 'Example shared student residence with study areas and secure access.', 'campusview@example.com', 'Available'
WHERE NOT EXISTS (SELECT 1 FROM accommodation WHERE name='Campus View Student Residence (Demo)');

INSERT INTO accommodation (name, location, description, contact_details, availability)
SELECT 'Harbour Road Student Lodge (Demo)', 'Harbour Road - 2 km from campus', 'Example furnished rooms with shared kitchen facilities.', 'harbourlodge@example.com', 'Available'
WHERE NOT EXISTS (SELECT 1 FROM accommodation WHERE name='Harbour Road Student Lodge (Demo)');

INSERT INTO accommodation (name, location, description, contact_details, availability)
SELECT 'Oak Residence (Demo)', 'North Campus Area', 'Example residence listing; currently fully occupied.', 'oakresidence@example.com', 'Unavailable'
WHERE NOT EXISTS (SELECT 1 FROM accommodation WHERE name='Oak Residence (Demo)');

-- 4. Work-integrated learning opportunities (fictional organisations)
INSERT INTO wil_opportunities (title, organisation, description, application_deadline, status)
SELECT 'Junior IT Support Intern', 'DemoTech Solutions', 'Assist with help-desk queries, device setup and basic troubleshooting.', '2027-02-28', 'Open'
WHERE NOT EXISTS (SELECT 1 FROM wil_opportunities WHERE title='Junior IT Support Intern' AND organisation='DemoTech Solutions');

INSERT INTO wil_opportunities (title, organisation, description, application_deadline, status)
SELECT 'Business Administration Trainee', 'Coastal Business Services (Demo)', 'Support office administration, reporting and customer-service activities.', '2027-03-15', 'Open'
WHERE NOT EXISTS (SELECT 1 FROM wil_opportunities WHERE title='Business Administration Trainee' AND organisation='Coastal Business Services (Demo)');

INSERT INTO wil_opportunities (title, organisation, description, application_deadline, status)
SELECT 'Digital Marketing Assistant', 'BrightPath Media (Demo)', 'Assist with campaign research, content planning and social-media reporting.', '2026-10-31', 'Closed'
WHERE NOT EXISTS (SELECT 1 FROM wil_opportunities WHERE title='Digital Marketing Assistant' AND organisation='BrightPath Media (Demo)');

-- 5. Tutors (fictional demonstration contacts)
INSERT INTO tutors (full_name, subject, contact_details, availability)
SELECT 'Thando Mkhize (Demo)', 'Database Systems', 'thando.tutor@example.com', 'Available'
WHERE NOT EXISTS (SELECT 1 FROM tutors WHERE full_name='Thando Mkhize (Demo)' AND subject='Database Systems');

INSERT INTO tutors (full_name, subject, contact_details, availability)
SELECT 'Ayesha Khan (Demo)', 'Business Management', 'ayesha.tutor@example.com', 'Available'
WHERE NOT EXISTS (SELECT 1 FROM tutors WHERE full_name='Ayesha Khan (Demo)' AND subject='Business Management');

INSERT INTO tutors (full_name, subject, contact_details, availability)
SELECT 'Liam Naidoo (Demo)', 'Programming Fundamentals', 'liam.tutor@example.com', 'Unavailable'
WHERE NOT EXISTS (SELECT 1 FROM tutors WHERE full_name='Liam Naidoo (Demo)' AND subject='Programming Fundamentals');

-- 6. Study groups
INSERT INTO study_groups (group_name, subject, description, meeting_details)
SELECT 'Database Study Circle', 'Database Systems', 'Peer learning group covering relational design, SQL and normalisation.', 'Library study area - Fridays at 14:00'
WHERE NOT EXISTS (SELECT 1 FROM study_groups WHERE group_name='Database Study Circle' AND subject='Database Systems');

INSERT INTO study_groups (group_name, subject, description, meeting_details)
SELECT 'Business Strategy Forum', 'Strategic Management', 'Discuss case studies, competitive strategy and assignment topics.', 'Online meeting - Tuesdays at 18:00'
WHERE NOT EXISTS (SELECT 1 FROM study_groups WHERE group_name='Business Strategy Forum' AND subject='Strategic Management');

INSERT INTO study_groups (group_name, subject, description, meeting_details)
SELECT 'Coding Beginners Group', 'Programming Fundamentals', 'Beginner-friendly practice sessions for Python and web development.', 'Computer Laboratory - Wednesdays at 15:00'
WHERE NOT EXISTS (SELECT 1 FROM study_groups WHERE group_name='Coding Beginners Group' AND subject='Programming Fundamentals');

COMMIT;

-- Verification: expected to show the number of records in each catalogue.
SELECT 'Campus resources' AS category, COUNT(*) AS total FROM resources
UNION ALL SELECT 'Library books', COUNT(*) FROM library_books
UNION ALL SELECT 'Accommodation listings', COUNT(*) FROM accommodation
UNION ALL SELECT 'WIL opportunities', COUNT(*) FROM wil_opportunities
UNION ALL SELECT 'Tutors', COUNT(*) FROM tutors
UNION ALL SELECT 'Study groups', COUNT(*) FROM study_groups;
