-- Hapus dulu jika ada duplikat (opsional)
-- DELETE FROM products WHERE slug LIKE 'icon-%';

-- Insert semua icon dengan slug unik
INSERT INTO products (id, name, slug, description, category, price, "imageUrl", tags, featured, downloads, "createdAt", "updatedAt") VALUES 
(gen_random_uuid(), 'Accessibility', 'icon-accessibility', 'Accessibility icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_accessibility.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Baby', 'icon-baby', 'Baby icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_Baby.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Badge Question Mark', 'icon-badge-question-mark', 'Badge Question Mark icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_badge-question-mark.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Closed Caption', 'icon-closed-caption', 'Closed Caption icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_closed-caption.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Contrast', 'icon-contrast', 'Contrast icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_contrast.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Ear Off', 'icon-ear-off', 'Ear Off icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_ear-off.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Ear', 'icon-ear', 'Ear icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_ear.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Eclipse', 'icon-eclipse', 'Eclipse icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_eclipse.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Eye Closed', 'icon-eye-closed', 'Eye Closed icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_eye-closed.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Eye Off', 'icon-eye-off', 'Eye Off icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_eye-off.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Eye', 'icon-eye', 'Eye icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_eye.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Glasses Square', 'icon-glasses-square', 'Glasses Square icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_glasses-square.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Glasses', 'icon-glasses', 'Glasses icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_glasses.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Human Standing', 'icon-human-standing', 'Human Standing icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_Human-standing.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Info Badge', 'icon-info-badge', 'Info Badge icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_info-badge.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Info', 'icon-info', 'Info icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_info.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Life Buoy', 'icon-life-buoy', 'Life Buoy icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_life-buoy.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Moon Star', 'icon-moon-star', 'Moon Star icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_moon-star.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Moon', 'icon-moon', 'Moon icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_moon.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Question Mark Circle', 'icon-question-mark-circle', 'Question Mark Circle icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_question-mark-circle.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Scan Eye', 'icon-scan-eye', 'Scan Eye icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_scan-eye.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Scan Search', 'icon-scan-search', 'Scan Search icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_scan-search.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Speech', 'icon-speech', 'Speech icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_speech.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Sun Dim', 'icon-sun-dim', 'Sun Dim icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_sun-dim.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Sun Medium', 'icon-sun-medium', 'Sun Medium icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_sun-medium.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Sun Moon', 'icon-sun-moon', 'Sun Moon icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_sun-moon.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Sun', 'icon-sun', 'Sun icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_sun.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Zoom In', 'icon-zoom-in', 'Zoom In icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_zoom-in.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW()),
(gen_random_uuid(), 'Zoom Out', 'icon-zoom-out', 'Zoom Out icon - koleksi premium untuk desain digital profesional', 'Icon', 0, '/icons/Icon_zoom-out.svg', ARRAY['Premium', 'Accessibility'], true, 0, NOW(), NOW());