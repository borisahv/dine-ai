-- Custom SQL migration file, put your code below! ---- Insert initial admin user if not exists
INSERT INTO users (id, email, password, first_name, last_name, created_at, updated_at)
SELECT 
    'd6513dad-fad0-4f6b-a01a-07783e25fc24',
    'first@admin.com',
    '$2b$10$qcismheVTGk7.s547BcQxegkc6.AFaaknuon8ynScW21Y9sd5Kvp6',
    'First',
    'Admin',
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
WHERE NOT EXISTS (
    SELECT 1 FROM users WHERE id = 'd6513dad-fad0-4f6b-a01a-07783e25fc24'
); 