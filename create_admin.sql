INSERT INTO users (name, email, password, role, phone, city, address, is_active, created_at, updated_at)
VALUES (
    'Mohammed Ahmed',
    'moood@gmail.com',
    '$2y$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYPkeOzHEu6', -- password: 09371234
    'admin',
    '0500000001',
    'Riyadh',
    'Admin Address',
    1,
    NOW(),
    NOW()
)
ON DUPLICATE KEY UPDATE
    role = 'admin',
    is_active = 1,
    password = '$2y$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYPkeOzHEu6';
