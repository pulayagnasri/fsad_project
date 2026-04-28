-- ============================================
-- Tourist Homestay & Local Guide Platform
-- MySQL Schema
-- ============================================

CREATE DATABASE IF NOT EXISTS homestay_db;
USE homestay_db;

CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('ADMIN', 'TOURIST', 'HOST', 'GUIDE') NOT NULL,
    phone VARCHAR(20),
    active BOOLEAN DEFAULT TRUE,
    INDEX idx_email (email),
    INDEX idx_role (role)
);

CREATE TABLE IF NOT EXISTS homestays (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    host_id BIGINT NOT NULL,
    title VARCHAR(200) NOT NULL,
    location VARCHAR(200) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    amenities TEXT,
    image_url VARCHAR(500),
    latitude DOUBLE,
    longitude DOUBLE,
    status ENUM('PENDING', 'APPROVED', 'REJECTED') DEFAULT 'PENDING',
    available BOOLEAN DEFAULT TRUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (host_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_location (location),
    INDEX idx_status (status),
    INDEX idx_price (price)
);

CREATE TABLE IF NOT EXISTS bookings (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    homestay_id BIGINT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    status ENUM('PENDING', 'CONFIRMED', 'REJECTED', 'CANCELLED', 'COMPLETED') DEFAULT 'PENDING',
    total_price DECIMAL(10, 2),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (homestay_id) REFERENCES homestays(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_homestay_id (homestay_id)
);

CREATE TABLE IF NOT EXISTS reviews (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    homestay_id BIGINT NOT NULL,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (homestay_id) REFERENCES homestays(id) ON DELETE CASCADE,
    UNIQUE KEY unique_review (user_id, homestay_id)
);

CREATE TABLE IF NOT EXISTS tourist_places (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    guide_id BIGINT NOT NULL,
    name VARCHAR(200) NOT NULL,
    location VARCHAR(200) NOT NULL,
    description TEXT,
    entry_fee DECIMAL(10, 2),
    timings VARCHAR(100),
    image_url VARCHAR(500),
    latitude DOUBLE,
    longitude DOUBLE,
    category VARCHAR(100),
    FOREIGN KEY (guide_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_location (location)
);

CREATE TABLE IF NOT EXISTS wishlist (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    homestay_id BIGINT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (homestay_id) REFERENCES homestays(id) ON DELETE CASCADE,
    UNIQUE KEY unique_wishlist (user_id, homestay_id)
);

CREATE TABLE IF NOT EXISTS reports (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    reporter_id BIGINT NOT NULL,
    subject VARCHAR(200),
    description TEXT,
    status ENUM('OPEN', 'RESOLVED', 'CLOSED') DEFAULT 'OPEN',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (reporter_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Seed Data (password for all: password123 BCrypt encoded)
INSERT INTO users (name, email, password, role) VALUES
('Admin User', 'admin@homestay.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'ADMIN'),
('John Host', 'host@homestay.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'HOST'),
('Jane Tourist', 'tourist@homestay.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'TOURIST'),
('Mike Guide', 'guide@homestay.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'GUIDE');

-- Additional hosts and guides
INSERT INTO users (name, email, password, role) VALUES
('Priya Host', 'priya@homestay.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'HOST'),
('Ravi Host', 'ravi@homestay.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'HOST'),
('Sunita Guide', 'sunita@homestay.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'GUIDE');

-- Homestays (host_id=2 is John, 5 is Priya, 6 is Ravi)
INSERT INTO homestays (host_id, title, location, description, price, amenities, category, latitude, longitude, status, available) VALUES
(2, 'Beachside Bliss Cottage', 'Goa, India', 'Wake up to ocean waves in this cozy beachside cottage with a private deck and stunning sea views.', 2500.00, 'WiFi, AC, Beach Access, Parking, Breakfast', 'Beach', 15.2993, 74.1240, 'APPROVED', true),
(2, 'Sunset Beach Villa', 'Kovalam, Kerala', 'Luxurious villa steps from the beach with a private pool and panoramic sunset views.', 5500.00, 'WiFi, AC, Pool, Beach Access, Kitchen, Parking', 'Beach', 8.3988, 76.9782, 'APPROVED', true),
(5, 'Himalayan Pine Retreat', 'Manali, Himachal Pradesh', 'Charming wooden cabin nestled among pine trees with breathtaking mountain views and fireplace.', 3200.00, 'WiFi, Fireplace, Mountain View, Parking, Breakfast', 'Mountain', 32.2396, 77.1887, 'APPROVED', true),
(5, 'Valley View Homestay', 'Munnar, Kerala', 'Peaceful homestay surrounded by tea gardens with misty mountain mornings and warm hospitality.', 1800.00, 'WiFi, Mountain View, Garden, Breakfast, Hot Water', 'Mountain', 10.0889, 77.0595, 'APPROVED', true),
(5, 'Coorg Coffee Estate Stay', 'Coorg, Karnataka', 'Stay on a working coffee plantation with guided estate tours and authentic Kodava cuisine.', 2800.00, 'WiFi, Garden, Breakfast, Coffee Tour, Parking', 'Nature', 12.3375, 75.8069, 'APPROVED', true),
(6, 'Heritage Haveli Suite', 'Jaipur, Rajasthan', 'Experience royal Rajasthani culture in a beautifully restored 200-year-old haveli in the old city.', 4200.00, 'WiFi, AC, Heritage Architecture, Rooftop, Breakfast', 'Heritage', 26.9124, 75.7873, 'APPROVED', true),
(6, 'Old Town Boutique Room', 'Varanasi, Uttar Pradesh', 'Charming room in a traditional guesthouse overlooking the sacred Ganges ghats.', 1500.00, 'WiFi, Ganga View, Rooftop, Breakfast', 'Heritage', 25.3176, 83.0062, 'APPROVED', true),
(6, 'Modern City Apartment', 'Mumbai, Maharashtra', 'Sleek, fully-equipped apartment in Bandra with easy access to restaurants, cafes and nightlife.', 3800.00, 'WiFi, AC, Kitchen, Gym, Parking, Netflix', 'City', 19.0596, 72.8295, 'APPROVED', true),
(2, 'Koramangala Studio', 'Bangalore, Karnataka', 'Stylish studio apartment in the heart of Koramangala, perfect for business and leisure travelers.', 2200.00, 'WiFi, AC, Kitchen, Laundry, 24/7 Security', 'City', 12.9352, 77.6245, 'APPROVED', true),
(5, 'Backwater Houseboat', 'Alleppey, Kerala', 'Unique floating homestay on the serene Kerala backwaters with traditional meals and sunset cruises.', 6000.00, 'WiFi, AC, Backwater View, All Meals, Boat Ride', 'Nature', 9.4981, 76.3388, 'APPROVED', true);

-- Tourist Places (guide_id=4 is Mike, 7 is Sunita)
INSERT INTO tourist_places (guide_id, name, location, description, entry_fee, timings, category, latitude, longitude) VALUES
(4, 'Calangute Beach', 'Goa, India', 'The largest and most popular beach in North Goa, known for its golden sands, water sports and vibrant shacks.', 0.00, 'Open 24 hours', 'Beach', 15.5440, 73.7528),
(4, 'Dudhsagar Waterfalls', 'Goa, India', 'One of India most spectacular waterfalls, a four-tiered cascade surrounded by dense forest.', 400.00, '6:00 AM - 6:00 PM', 'Nature', 15.3144, 74.3144),
(4, 'Amber Fort', 'Jaipur, Rajasthan', 'Magnificent hilltop fort with stunning Rajput architecture, intricate mirror work and elephant rides.', 200.00, '8:00 AM - 5:30 PM', 'Heritage', 26.9855, 75.8513),
(4, 'Rohtang Pass', 'Manali, Himachal Pradesh', 'High mountain pass at 3978m offering panoramic Himalayan views, snow activities and adventure sports.', 550.00, '8:00 AM - 4:00 PM (May-Oct)', 'Mountain', 32.3717, 77.2432),
(7, 'Varkala Cliff Beach', 'Varkala, Kerala', 'Stunning red laterite cliffs overlooking the Arabian Sea with natural spring water and yoga retreats.', 0.00, 'Open 24 hours', 'Beach', 8.7379, 76.7163),
(7, 'Periyar Wildlife Sanctuary', 'Thekkady, Kerala', 'Famous tiger reserve with boat safaris on Periyar Lake offering sightings of elephants, tigers and exotic birds.', 300.00, '6:00 AM - 6:00 PM', 'Nature', 9.4653, 77.1649),
(7, 'Hampi Ruins', 'Hampi, Karnataka', 'UNESCO World Heritage Site with magnificent ruins of the Vijayanagara Empire spread across a surreal boulder landscape.', 40.00, '6:00 AM - 6:00 PM', 'Heritage', 15.3350, 76.4600),
(4, 'Gateway of India', 'Mumbai, Maharashtra', 'Iconic 26-metre arch monument built during the British Raj, overlooking the Arabian Sea and Mumbai harbour.', 0.00, 'Open 24 hours', 'Heritage', 18.9220, 72.8347),
(7, 'Munnar Tea Gardens', 'Munnar, Kerala', 'Vast rolling hills covered in lush green tea plantations with a tea museum and factory tours.', 150.00, '9:00 AM - 5:00 PM', 'Nature', 10.0889, 77.0595),
(4, 'Leh Palace', 'Leh, Ladakh', 'Nine-storey ruined palace overlooking Leh town with spectacular views of the Stok Kangri mountain range.', 100.00, '7:00 AM - 4:00 PM', 'Mountain', 34.1642, 77.5847);
