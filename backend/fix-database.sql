-- Clean-Auth Database Schema Fix
-- This script fixes the database schema to match the code

USE authstack;

-- 1. Fix password field to allow NULL for OAuth users
ALTER TABLE users MODIFY password VARCHAR(255) NULL;

-- 2. Verify OTP table structure (should already exist with correct schema)
-- The code now matches this schema:
-- otps (id, type, value, otp, purpose, expiresAt, isUsed, usedAt, attempts, ipAddress, userAgent, createdAt, updatedAt, deletedAt)

-- If you want a simpler OTP table (optional), you can recreate it:
-- DROP TABLE IF EXISTS otps;
-- CREATE TABLE otps (
--     email VARCHAR(255) PRIMARY KEY,
--     otp VARCHAR(6) NOT NULL,
--     expiresAt TIMESTAMP NOT NULL,
--     createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     INDEX idx_expires (expiresAt)
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. Verify users table has correct structure
DESCRIBE users;
DESCRIBE otps;

-- 4. Test connection
SELECT 'Database schema check complete' as status;
