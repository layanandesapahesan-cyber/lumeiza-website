-- Hapus duplicate icon products berdasarkan slug unik
DELETE FROM "Product" p1 
USING "Product" p2 
WHERE p1.ctid <> p2.ctid 
  AND p1.slug = p2.slug 
  AND p1.category = 'Icon';

-- Hapus icon products yang pakai path local (untuk insert ulang)
DELETE FROM "Product" WHERE category = 'Icon' AND "imageUrl" LIKE '/Icons/%';

-- Siap untuk INSERT baru tanpa error unique slug
SELECT 'Cleanup selesai. Jalankan prisma/insert-icons.sql sekarang.' as status;

