-- Tạo database và bảng users cho đăng nhập/đăng ký
CREATE DATABASE IF NOT EXISTS it23m
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE it23m;

DROP TABLE IF EXISTS offers;
DROP TABLE IF EXISTS trips;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('traveler', 'guide') NOT NULL DEFAULT 'traveler',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE trips (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  duration VARCHAR(50),
  price DECIMAL(10,2),
  location VARCHAR(255),
  image_url VARCHAR(500),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE offers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  sender_email VARCHAR(255) NOT NULL,
  fee DECIMAL(10,2) NOT NULL,
  offer_text TEXT NOT NULL,
  trip_title VARCHAR(255),
  trip_location VARCHAR(255),
  status ENUM('pending', 'accepted', 'rejected') NOT NULL DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Thêm user mẫu với mật khẩu đã hash bằng bcrypt
-- password gốc: 1234567890
INSERT INTO users (first_name, last_name, email, password_hash, role)
VALUES (
  'Test',
  'User',
  'user@test.com',
  '$2b$10$qgfr906uNfh.EfDmwK4vLO7YoKu3FpQ/xsf6oTc2SjoAXuPnC8zWu',
  'traveler'
);

-- Thêm user mẫu với mật khẩu đã hash bằng bcrypt
-- password gốc: 1234567890
INSERT INTO users (first_name, last_name, email, password_hash, role)
VALUES (
  'Guide',
  'Test',
  'guide@test.com',
  '$2b$10$qgfr906uNfh.EfDmwK4vLO7YoKu3FpQ/xsf6oTc2SjoAXuPnC8zWu',
  'guide'
);

-- Thêm trips mẫu
INSERT INTO trips (title, duration, price, location, image_url)
VALUES 
  ('Danang - Ba Na - Hoi An Tour', '3 days', 400.00, 'Danang, Vietnam', 'assets/images/sunrise.png'),
  ('Ho Chi Minh City Discovery', '2 days', 350.00, 'Ho Chi Minh City, Vietnam', 'assets/images/patrick.png'),
  ('Danang Beach & Culture', '2 days', 380.00, 'Danang, Vietnam', 'assets/images/sunrise.png'),
  ('Saigon Street Food Tour', '1 day', 150.00, 'Ho Chi Minh City, Vietnam', 'assets/images/patrick.png'),
  ('Hoi An Ancient Town Walking', '1 day', 120.00, 'Hoi An, Vietnam', 'assets/images/sunrise.png'),
  ('Mekong Delta Adventure', '2 days', 320.00, 'Hochiminh, Vietnam', 'assets/images/patrick.png'),
  ('Vietnam Cultural Experience', '3 days', 450.00, 'Hochiminh, Vietnam', 'assets/images/sunrise.png');

-- Thêm offer mẫu
INSERT INTO offers (sender_email, fee, offer_text, trip_title, trip_location)
VALUES (
  'user@test.com',
  15.00,
  'I can show you the best food and hidden spots in Danang.',
  'Danang City Tour',
  'Danang, Vietnam'
);

-- Thêm columns cho profile management
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone VARCHAR(20);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
