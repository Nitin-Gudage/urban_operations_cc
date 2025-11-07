-- Seed additional users (12 total)
INSERT INTO users (name, email, password, role, avatar)
VALUES
('Alice Johnson', 'alice1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'operator', NULL),
('Bob Smith', 'bob1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'viewer', NULL),
('Carol White', 'carol1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'operator', NULL),
('David Lee', 'david1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'viewer', NULL),
('Eve Brown', 'eve1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'operator', NULL),
('Frank Green', 'frank1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'viewer', NULL),
('Grace Kim', 'grace1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'operator', NULL),
('Henry Clark', 'henry1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'viewer', NULL),
('Ivy Adams', 'ivy1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'operator', NULL),
('Jack Wilson', 'jack1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'viewer', NULL),
('Kate Turner', 'kate1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'operator', NULL),
('Liam Scott', 'liam1@uocc.com', '$2a$10$9K8VxJ8zzXzfqVu8M2xh3eZ3yf3bvbXz3JxF.xGQxWxFxH6xJ5xKm', 'viewer', NULL);

-- Seed additional sensors (12 total entries)
INSERT INTO sensors (name, type, status, location, last_reading)
VALUES
('AQ-201', 'air_quality', 'online', JSON_OBJECT('lat', 40.71, 'lng', -74.00, 'address', 'Zone A'), JSON_OBJECT('value', 70, 'unit', 'AQI', 'timestamp', NOW())),
('AQ-202', 'air_quality', 'offline', JSON_OBJECT('lat', 40.72, 'lng', -73.99, 'address', 'Zone B'), JSON_OBJECT('value', 0, 'unit', 'AQI', 'timestamp', NOW())),
('TF-301', 'traffic', 'online', JSON_OBJECT('lat', 40.73, 'lng', -73.98, 'address', 'Zone C'), JSON_OBJECT('value', 110, 'unit', 'veh/min', 'timestamp', NOW())),
('TF-302', 'traffic', 'maintenance', JSON_OBJECT('lat', 40.74, 'lng', -73.97, 'address', 'Zone D'), JSON_OBJECT('value', 0, 'unit', 'veh/min', 'timestamp', NOW())),
('NS-401', 'noise', 'online', JSON_OBJECT('lat', 40.75, 'lng', -73.96, 'address', 'Zone E'), JSON_OBJECT('value', 68, 'unit', 'dB', 'timestamp', NOW())),
('NS-402', 'noise', 'online', JSON_OBJECT('lat', 40.76, 'lng', -73.95, 'address', 'Zone F'), JSON_OBJECT('value', 72, 'unit', 'dB', 'timestamp', NOW())),
('WT-501', 'water', 'online', JSON_OBJECT('lat', 40.77, 'lng', -73.94, 'address', 'Zone G'), JSON_OBJECT('value', 6.4, 'unit', 'pH', 'timestamp', NOW())),
('WT-502', 'water', 'offline', JSON_OBJECT('lat', 40.78, 'lng', -73.93, 'address', 'Zone H'), JSON_OBJECT('value', 0, 'unit', 'pH', 'timestamp', NOW())),
('WE-601', 'weather', 'online', JSON_OBJECT('lat', 40.79, 'lng', -73.92, 'address', 'Zone I'), JSON_OBJECT('value', 29.5, 'unit', 'C', 'timestamp', NOW())),
('WE-602', 'weather', 'online', JSON_OBJECT('lat', 40.80, 'lng', -73.91, 'address', 'Zone J'), JSON_OBJECT('value', 30.1, 'unit', 'C', 'timestamp', NOW())),
('AQ-203', 'air_quality', 'online', JSON_OBJECT('lat', 40.805, 'lng', -73.905, 'address', 'Zone K'), JSON_OBJECT('value', 82, 'unit', 'AQI', 'timestamp', NOW())),
('NS-403', 'noise', 'maintenance', JSON_OBJECT('lat', 40.815, 'lng', -73.895, 'address', 'Zone L'), JSON_OBJECT('value', 0, 'unit', 'dB', 'timestamp', NOW()));

-- Seed additional cameras (12 total entries)
INSERT INTO cameras (name, location, status, stream_url, recording_enabled)
VALUES
('CAM-11', JSON_OBJECT('lat', 40.70, 'lng', -74.01, 'address', 'Junction 1'), 'online', 'rtsp://stream/cam11', TRUE),
('CAM-12', JSON_OBJECT('lat', 40.71, 'lng', -74.02, 'address', 'Junction 2'), 'online', 'rtsp://stream/cam12', TRUE),
('CAM-13', JSON_OBJECT('lat', 40.72, 'lng', -74.03, 'address', 'Junction 3'), 'maintenance', 'rtsp://stream/cam13', FALSE),
('CAM-14', JSON_OBJECT('lat', 40.73, 'lng', -74.04, 'address', 'Junction 4'), 'offline', 'rtsp://stream/cam14', FALSE),
('CAM-15', JSON_OBJECT('lat', 40.74, 'lng', -74.05, 'address', 'Junction 5'), 'online', 'rtsp://stream/cam15', TRUE),
('CAM-16', JSON_OBJECT('lat', 40.75, 'lng', -74.06, 'address', 'Junction 6'), 'online', 'rtsp://stream/cam16', TRUE),
('CAM-17', JSON_OBJECT('lat', 40.76, 'lng', -74.07, 'address', 'Junction 7'), 'online', 'rtsp://stream/cam17', TRUE),
('CAM-18', JSON_OBJECT('lat', 40.77, 'lng', -74.08, 'address', 'Junction 8'), 'maintenance', 'rtsp://stream/cam18', FALSE),
('CAM-19', JSON_OBJECT('lat', 40.78, 'lng', -74.09, 'address', 'Junction 9'), 'online', 'rtsp://stream/cam19', TRUE),
('CAM-20', JSON_OBJECT('lat', 40.79, 'lng', -74.10, 'address', 'Junction 10'), 'offline', 'rtsp://stream/cam20', FALSE),
('CAM-21', JSON_OBJECT('lat', 40.795, 'lng', -74.11, 'address', 'Junction 11'), 'online', 'rtsp://stream/cam21', TRUE),
('CAM-22', JSON_OBJECT('lat', 40.805, 'lng', -74.12, 'address', 'Junction 12'), 'online', 'rtsp://stream/cam22', TRUE);

-- Seed additional incidents (12 total entries)
INSERT INTO incidents (title, description, status, severity, type, location, reported_at, assigned_to, tags)
VALUES
('Water Leak - Sector 4', 'Water pipe leak reported near Sector 4.', 'active', 'medium', 'infrastructure', JSON_OBJECT('lat', 40.70, 'lng', -74.00, 'address', 'Sector 4'), NOW(), 'Water Dept', JSON_ARRAY('water','leak')),
('Traffic Jam - Downtown', 'Heavy congestion reported downtown.', 'active', 'high', 'infrastructure', JSON_OBJECT('lat', 40.71, 'lng', -74.01, 'address', 'Downtown'), NOW(), 'Traffic Control', JSON_ARRAY('traffic','congestion')),
('Air Quality Alert - West', 'High AQI detected in western zone.', 'investigating', 'high', 'environment', JSON_OBJECT('lat', 40.72, 'lng', -74.02, 'address', 'West Zone'), NOW(), 'Env Dept', JSON_ARRAY('air','alert')),
('Noise Complaint - Market', 'Loud construction noise reports.', 'active', 'low', 'environment', JSON_OBJECT('lat', 40.73, 'lng', -74.03, 'address', 'Market Area'), NOW(), 'City Ops', JSON_ARRAY('noise','construction')),
('Transformer Fire - North', 'Fire near transformer station.', 'resolved', 'critical', 'infrastructure', JSON_OBJECT('lat', 40.74, 'lng', -74.04, 'address', 'North Station'), NOW(), 'Fire Dept', JSON_ARRAY('fire','power')),
('Flooding - Riverside', 'Rising water levels noted.', 'active', 'high', 'environment', JSON_OBJECT('lat', 40.75, 'lng', -74.05, 'address', 'Riverside'), NOW(), 'Disaster Mgmt', JSON_ARRAY('flood','river')),
('Signal Failure - East', 'Traffic signal malfunction.', 'investigating', 'medium', 'infrastructure', JSON_OBJECT('lat', 40.76, 'lng', -74.06, 'address', 'East Cross'), NOW(), 'Traffic Control', JSON_ARRAY('signal','traffic')),
('CCTV Offline - Mall', 'Camera offline at city mall.', 'active', 'low', 'security', JSON_OBJECT('lat', 40.77, 'lng', -74.07, 'address', 'City Mall'), NOW(), 'Security', JSON_ARRAY('cctv','offline')),
('Gas Leak - Block B', 'Suspected gas leak in Block B.', 'active', 'critical', 'security', JSON_OBJECT('lat', 40.78, 'lng', -74.08, 'address', 'Block B'), NOW(), 'Emergency', JSON_ARRAY('gas','leak')),
('Tree Fallen - Park', 'Tree fallen blocking path.', 'resolved', 'low', 'environment', JSON_OBJECT('lat', 40.79, 'lng', -74.09, 'address', 'Central Park'), NOW(), 'Parks Dept', JSON_ARRAY('tree','blockage')),
('Road Damage - Highway', 'Potholes and cracks reported.', 'active', 'medium', 'infrastructure', JSON_OBJECT('lat', 40.795, 'lng', -74.095, 'address', 'Highway 1'), NOW(), 'Roadworks', JSON_ARRAY('road','damage')),
('Power Outage - South', 'Area-wide power outage.', 'active', 'high', 'infrastructure', JSON_OBJECT('lat', 40.805, 'lng', -74.105, 'address', 'South District'), NOW(), 'Electrical Dept', JSON_ARRAY('power','outage'));

-- Seed sensor readings for first 5 sensors (5 readings each)
INSERT INTO sensor_readings (sensor_id, value, `timestamp`, metadata)
SELECT s.id, v.val, DATE_SUB(NOW(), INTERVAL v.h HOUR), JSON_OBJECT('source','auto','seq',v.h)
FROM sensors s
JOIN (
  SELECT 0 AS h, 75.0 AS val UNION ALL
  SELECT 1, 76.5 UNION ALL
  SELECT 2, 78.2 UNION ALL
  SELECT 3, 80.1 UNION ALL
  SELECT 4, 79.0
) v
JOIN (SELECT id FROM sensors ORDER BY id LIMIT 5) s5 ON s.id = s5.id;
