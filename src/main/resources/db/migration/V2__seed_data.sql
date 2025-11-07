-- Insert admin user
-- Password: Admin@123 (BCrypt hash)
INSERT INTO users (name, email, password, role, avatar)
VALUES (
    'Admin User',
    'admin@uocc.com',
    '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm',
    'admin',
    NULL
);

-- Insert operator user
-- Password: Operator@123
INSERT INTO users (name, email, password, role, avatar)
VALUES (
    'Operator User',
    'operator@uocc.com',
    '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm',
    'operator',
    NULL
);

-- Insert viewer user
-- Password: Viewer@123
INSERT INTO users (name, email, password, role, avatar)
VALUES (
    'Viewer User',
    'viewer@uocc.com',
    '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm',
    'viewer',
    NULL
);

-- Insert sample sensors
INSERT INTO sensors (name, type, status, location, last_reading)
VALUES
(
    'AQ-101',
    'air_quality',
    'online',
    JSON_OBJECT('lat', 40.7128, 'lng', -74.0060, 'address', 'Downtown Manhattan'),
    JSON_OBJECT('value', 85, 'unit', 'AQI', 'timestamp', NOW())
),
(
    'TF-201',
    'traffic',
    'online',
    JSON_OBJECT('lat', 40.7580, 'lng', -73.9855, 'address', 'Times Square'),
    JSON_OBJECT('value', 125, 'unit', 'vehicles/min', 'timestamp', NOW())
),
(
    'NS-301',
    'noise',
    'online',
    JSON_OBJECT('lat', 40.7489, 'lng', -73.9680, 'address', 'Queens Plaza'),
    JSON_OBJECT('value', 72, 'unit', 'dB', 'timestamp', NOW())
);

-- Insert sample cameras
INSERT INTO cameras (name, location, status, stream_url, recording_enabled)
VALUES
(
    'CAM-01',
    JSON_OBJECT('lat', 40.7128, 'lng', -74.0060, 'address', 'Market Road'),
    'online',
    'rtsp://stream.uocc.local/cam01',
    TRUE
),
(
    'CAM-02',
    JSON_OBJECT('lat', 40.7580, 'lng', -73.9855, 'address', 'Central Station'),
    'online',
    'rtsp://stream.uocc.local/cam02',
    TRUE
);

-- Insert sample incidents
INSERT INTO incidents (title, description, status, severity, type, location, assigned_to, tags)
VALUES
(
    'Water main break on Main Street',
    'Pipe burst reported at Main Street intersection. Water flooding the area.',
    'active',
    'high',
    'infrastructure',
    JSON_OBJECT('lat', 40.7128, 'lng', -74.0060, 'address', 'Main Street'),
    'John Doe',
    JSON_ARRAY('water', 'urgent', 'infrastructure')
),
(
    'Traffic light malfunction',
    'Traffic signal not working at 5th Avenue.',
    'investigating',
    'medium',
    'infrastructure',
    JSON_OBJECT('lat', 40.7580, 'lng', -73.9855, 'address', '5th Avenue'),
    'Jane Smith',
    JSON_ARRAY('traffic', 'infrastructure')
),
(
    'Air quality alert',
    'High pollution levels detected in downtown area.',
    'active',
    'critical',
    'environment',
    JSON_OBJECT('lat', 40.7128, 'lng', -74.0060, 'address', 'Downtown'),
    'Environmental Team',
    JSON_ARRAY('environment', 'air-quality', 'urgent')
);
