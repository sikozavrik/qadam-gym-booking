-- Qadam Gym Booking System — Seed Data (Demo Studios, Workouts, Users & Bookings)
-- Safe to run multiple times (idempotent via ON CONFLICT DO NOTHING / lookup guards).

BEGIN;

-- 1. Demo Users (password_hash is a placeholder; configure real credentials via environment/app registration)
INSERT INTO users (phone, full_name, password_hash, role, is_frozen, subscription_end)
SELECT '+77770000000', 'Qadam Admin', '$2b$12$PLACEHOLDER_HASH_DO_NOT_USE_IN_PROD', 'admin', FALSE, '2027-12-31 23:59:59+00'
WHERE NOT EXISTS (SELECT 1 FROM users WHERE phone = '+77770000000');

INSERT INTO users (phone, full_name, password_hash, role, is_frozen, subscription_end)
SELECT '+77011112233', 'Aruzhan K.', '$2b$12$PLACEHOLDER_HASH_DO_NOT_USE_IN_PROD', 'user', FALSE, '2027-06-30 23:59:59+00'
WHERE NOT EXISTS (SELECT 1 FROM users WHERE phone = '+77011112233');

INSERT INTO users (phone, full_name, password_hash, role, is_frozen, subscription_end)
SELECT '+77059998877', 'Daniyar M.', '$2b$12$PLACEHOLDER_HASH_DO_NOT_USE_IN_PROD', 'user', FALSE, '2027-03-31 23:59:59+00'
WHERE NOT EXISTS (SELECT 1 FROM users WHERE phone = '+77059998877');

-- 2. Demo Studios in Almaty (Gym, Yoga, CrossFit, Swimming)
INSERT INTO studios (name, category, address)
SELECT 'Qadam Gym Almaty', 'Gym', 'Abay Ave 44, Almaty'
WHERE NOT EXISTS (SELECT 1 FROM studios WHERE name = 'Qadam Gym Almaty');

INSERT INTO studios (name, category, address)
SELECT 'Aura Yoga Space', 'Yoga', 'Baitursynov St 98, Almaty'
WHERE NOT EXISTS (SELECT 1 FROM studios WHERE name = 'Aura Yoga Space');

INSERT INTO studios (name, category, address)
SELECT 'Nomad CrossFit Box', 'CrossFit', 'Satpayev St 22, Almaty'
WHERE NOT EXISTS (SELECT 1 FROM studios WHERE name = 'Nomad CrossFit Box');

INSERT INTO studios (name, category, address)
SELECT 'Almaty Aqua Club', 'Swimming', 'Timiryazev St 42, Almaty'
WHERE NOT EXISTS (SELECT 1 FROM studios WHERE name = 'Almaty Aqua Club');

-- 3. Demo Workouts
INSERT INTO workouts (studio_id, title, start_time, max_spots, booked_spots)
SELECT s.id, 'Functional Strength', NOW() + INTERVAL '2 hours', 16, 5
FROM studios s
WHERE s.name = 'Qadam Gym Almaty'
  AND NOT EXISTS (
      SELECT 1 FROM workouts w WHERE w.studio_id = s.id AND w.title = 'Functional Strength'
  );

INSERT INTO workouts (studio_id, title, start_time, max_spots, booked_spots)
SELECT s.id, 'Vinyasa Flow', NOW() + INTERVAL '3 hours', 12, 9
FROM studios s
WHERE s.name = 'Aura Yoga Space'
  AND NOT EXISTS (
      SELECT 1 FROM workouts w WHERE w.studio_id = s.id AND w.title = 'Vinyasa Flow'
  );

INSERT INTO workouts (studio_id, title, start_time, max_spots, booked_spots)
SELECT s.id, 'WOD Endurance', NOW() + INTERVAL '4 hours', 16, 15
FROM studios s
WHERE s.name = 'Nomad CrossFit Box'
  AND NOT EXISTS (
      SELECT 1 FROM workouts w WHERE w.studio_id = s.id AND w.title = 'WOD Endurance'
  );

INSERT INTO workouts (studio_id, title, start_time, max_spots, booked_spots)
SELECT s.id, 'Morning Swim', NOW() + INTERVAL '18 hours', 10, 2
FROM studios s
WHERE s.name = 'Almaty Aqua Club'
  AND NOT EXISTS (
      SELECT 1 FROM workouts w WHERE w.studio_id = s.id AND w.title = 'Morning Swim'
  );

-- 4. Demo Booking with unique QR code
INSERT INTO bookings (user_id, workout_id, qr_code, status)
SELECT u.id, w.id, 'QADAM-DEMO-101', 'confirmed'
FROM users u
CROSS JOIN workouts w
JOIN studios s ON w.studio_id = s.id
WHERE u.phone = '+77011112233'
  AND s.name = 'Qadam Gym Almaty'
  AND w.title = 'Functional Strength'
  AND NOT EXISTS (SELECT 1 FROM bookings b WHERE b.qr_code = 'QADAM-DEMO-101');

COMMIT;
