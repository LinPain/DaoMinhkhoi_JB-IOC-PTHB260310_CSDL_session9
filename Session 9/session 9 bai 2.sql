CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    email VARCHAR(150) NOT NULL,
    username VARCHAR(100)
);

INSERT INTO Users (email, username) VALUES 
('admin@gmail.com', 'administrator'),
('user1@yahoo.com', 'nguyenvana'),
('example@example.com', 'testuser'),
('contact@company.com', 'support');

CREATE INDEX idx_users_email_hash ON Users USING HASH (email);

EXPLAIN SELECT * FROM Users WHERE email = 'example@example.com';

