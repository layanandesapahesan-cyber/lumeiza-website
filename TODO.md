# Step-by-Step: Menambahkan File SVG Icon ke Galeri Page

Project sudah siap dengan model Product di Prisma, folder `public/Icons/` berisi SVG icons, dan galeri page yang menampilkan category='Icon'.

## Steps:

### 1. Pilih SVG Icon (sudah ada di `public/Icons/`)
```
Examples:
- public/Icons/Icon_accessibility.svg
- public/Icons/Icon_eye.svg
- public/Icons/Icon_zoom-in.svg
```
Path di app: `/Icons/nama-icon.svg`

### 2. Tambah Entry Product di Database via Prisma Studio (Recommended - No Code Edit)
```
npx prisma studio
```
- Buka http://localhost:5984
- Table 'Product' → Add Record:
  | Field | Value Example |
  |-------|---------------|
  | name | Accessibility Icon |
  | slug | icon-accessibility (unique, lowercase-with-hyphen) |
  | category | Icon |
  | imageUrl | /Icons/Icon_accessibility.svg |
  | fileUrl | /Icons/Icon_accessibility.svg (untuk download) |
  | description | Icon aksesibilitas untuk UI/UX |
  | price | null or 0 |
  | tags | ['New'] |
  | featured | true |
  | downloads | 0 |

Save → icon langsung muncul di galeri.

### 3. Test
```
pnpm dev
```
Buka http://localhost:3000/galeri?kategori=Icon
- Click icon → lihat detail page
- Download button muncul jika fileUrl set

### 4. Bulk Add Multiple Icons (Optional)
Edit `prisma/insert-icons.sql`:
```
UPDATE imageUrl = '/Icons/Icon_accessibility.svg',
fileUrl = '/Icons/Icon_accessibility.svg'
```
Jalankan:
```
npx prisma db execute --file=prisma/insert-icons.sql
```

### 5. Update Seed untuk Future Reset
Edit `prisma/seed.ts` gunakan local paths alih-alih Unsplash.

## Dependencies Check
- ✅ Prisma schema has Product model
- ✅ public/Icons/ exists with SVGs
- ✅ Galeri page filters category='Icon'

Next step: Run `npx prisma studio` and add your SVG product.

