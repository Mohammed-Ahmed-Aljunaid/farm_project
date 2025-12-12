-- إنشاء مستخدم مسؤول تجريبي
INSERT INTO users (name, email, password, role, phone, city, address, is_active, created_at, updated_at)
VALUES (
    'Test Admin',
    'testadmin@example.com',
    '$2y$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYPkeOzHEu6', -- admin123
    'admin',
    '0501234567',
    'Riyadh',
    'Test Street',
    1,
    NOW(),
    NOW()
);

-- إنشاء مستخدم مزارع تجريبي
INSERT INTO users (name, email, password, role, user_type, phone, city, address, is_active, created_at, updated_at)
VALUES (
    'Test Farmer',
    'testfarmer@example.com',
    '$2y$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYPkeOzHEu6', -- farmer123
    'farmer',
    'individual',
    '0507654321',
    'Jeddah',
    'Farm Street',
    1,
    NOW(),
    NOW()
);
