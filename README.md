# COTS PPB - Aplikasi Resep Masakan

Aplikasi Flutter untuk mengelola resep masakan dengan integrasi Supabase.

## Screenshot

| Beranda | Daftar Resep | Detail Resep | Tambah Resep |
|---------|--------------|--------------|--------------|
| ![Beranda](screenshots/beranda.jpg) | ![Daftar Resep](screenshots/daftar_resep.jpg) | ![Detail Resep](screenshots/detail_resep.jpg) | ![Tambah Resep](screenshots/tambah_resep.jpg) |

## Fitur
- 📊 Dashboard dengan statistik resep
- 📋 Daftar resep dengan filter kategori
- 📖 Detail resep (bahan, langkah, catatan)
- ➕ Tambah resep baru
- ✏️ Edit catatan resep

## Struktur Folder
```
lib/
├── config/           # Konfigurasi Supabase
├── controllers/      # State management
├── design_system/    # Colors, typography, spacing
├── models/           # Model data
├── presentation/
│   ├── pages/        # 4 halaman utama
│   └── widgets/      # Komponen reusable
└── services/         # API service
```

## Halaman
1. **Beranda** - Dashboard statistik dan resep terbaru
2. **Daftar Resep** - List dengan filter kategori
3. **Detail Resep** - Informasi lengkap resep
4. **Tambah Resep** - Form input resep baru

## Teknologi
- Flutter
- Provider (State Management)
- Supabase (Backend)
- HTTP (API calls)

## Cara Menjalankan
```bash
flutter pub get
flutter run
```

## API Endpoints
- GET `/rest/v1/recipes` - Ambil semua resep
- GET `/rest/v1/recipes?category=eq.{category}` - Filter kategori
- POST `/rest/v1/recipes` - Tambah resep
- PATCH `/rest/v1/recipes?id=eq.{id}` - Update catatan

## Design System
| Warna | Hex |
|-------|-----|
| Primary | #2F8BFF |
| Background | #F7F0FA |
| Surface | #FFFFFF |
| Text | #0F172A |
| Muted | #64748B |
| Border | #E2E8F0 |
| Danger | #EF4444 |

---
**COTS_PPB_2311104054_Ahmad-Al-Farizi**
