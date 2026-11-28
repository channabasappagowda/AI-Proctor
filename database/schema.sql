-- Database setup for The Online Exam Proctor.
-- NOTE: This file was reconstructed from the SQL used in app.py (table "students"
-- with columns ID, Name, Email, Password, Role). Compare it with your own database
-- if you already have one.
--
-- Run it with:   mysql -u root -p < database/schema.sql

CREATE DATABASE IF NOT EXISTS examproctordb;
USE examproctordb;

CREATE TABLE IF NOT EXISTS students (
    ID       INT AUTO_INCREMENT PRIMARY KEY,
    Name     VARCHAR(100) NOT NULL,
    Email    VARCHAR(150) NOT NULL,
    Password VARCHAR(255) NOT NULL,   -- stores a password HASH, so it must be at least 255 long
    Role     VARCHAR(20)  NOT NULL DEFAULT 'STUDENT'   -- 'STUDENT' or any other value (e.g. 'ADMIN') for admins
);

-- If you ALREADY have a "students" table, widen the Password column once, before running the app:
--   ALTER TABLE students MODIFY Password VARCHAR(255) NOT NULL;
-- Existing plain-text passwords keep working and are converted to hashes automatically
-- the next time each person logs in.

-- Create your first admin account. Do NOT put a plain password here; generate a hash first:
--   python -c "from werkzeug.security import generate_password_hash as g; print(g('YOUR_PASSWORD'))"
-- then paste the printed value below (remove the leading "-- ") and run it:
-- INSERT INTO students (Name, Email, Password, Role)
-- VALUES ('Admin', 'admin@example.com', 'PASTE_THE_HASH_HERE', 'ADMIN');
--
-- Students are normally added from the admin "Students" page after logging in as admin.
