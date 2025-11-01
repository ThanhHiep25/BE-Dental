-- Backfill user_profiles and user_preferences from existing users table
-- Run after V2 (create tables)

-- Insert profiles (include avatar_url if present)
INSERT INTO user_profiles (user_id, avatar_url, created_at, updated_at)
SELECT u.id, u.avatar_url, NOW(), NOW()
FROM users u
WHERE NOT EXISTS (SELECT 1 FROM user_profiles p WHERE p.user_id = u.id);

-- If any users later received avatar_url but profile existed without it, update profiles
UPDATE user_profiles p
JOIN users u ON p.user_id = u.id
SET p.avatar_url = u.avatar_url
WHERE (p.avatar_url IS NULL OR p.avatar_url = '')
  AND (u.avatar_url IS NOT NULL AND u.avatar_url <> '');

-- Insert preferences from users (use sensible defaults)
INSERT INTO user_preferences (user_id, theme_preference, language_preference, notification_preference, created_at, updated_at)
SELECT u.id,
       COALESCE(u.theme_preference, 'light'),
       COALESCE(u.language_preference, 'vi'),
       COALESCE(u.notification_preference, 'EMAIL'),
       NOW(), NOW()
FROM users u
WHERE NOT EXISTS (SELECT 1 FROM user_preferences p WHERE p.user_id = u.id);

-- If any users later updated their preference columns, synchronize them into user_preferences
UPDATE user_preferences p
JOIN users u ON p.user_id = u.id
SET p.theme_preference = COALESCE(u.theme_preference, p.theme_preference),
    p.language_preference = COALESCE(u.language_preference, p.language_preference),
    p.notification_preference = COALESCE(u.notification_preference, p.notification_preference),
    p.updated_at = NOW()
WHERE (u.theme_preference IS NOT NULL OR u.language_preference IS NOT NULL OR u.notification_preference IS NOT NULL);
