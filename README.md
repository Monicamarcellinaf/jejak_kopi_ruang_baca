# ☕ Jejak Kopi & Ruang Baca

Aplikasi mobile & web berbasis **Flutter** untuk mencatat kunjungan ke kedai kopi, ruang baca, dan kafe di Bandung, melihat titik lokasi pada peta interaktif, serta mengumpulkan lencana (*badge*) eksplorasi.

---

<<<<<<< HEAD
=======
## ℹ️ About Aplikasi

**Jejak Kopi & Ruang Baca** adalah aplikasi berbasis Flutter yang dirancang untuk membantu pengguna mencatat kunjungan ke berbagai kedai kopi dan ruang baca, melihat titik lokasi pada peta interaktif berbasis OpenStreetMap, serta membuka lencana (*badge*) sesuai riwayat kunjungan.

- **Nama Aplikasi:** Jejak Kopi & Ruang Baca
- **Fitur Utama:** Autentikasi pengguna, eksplorasi spot, peta interaktif, sistem lencana, dan informasi akun/logout
- **Copyright:** Copyright by Monica_24552011249

---

>>>>>>> ade2d25a54746bd25f068852d5c5b22e8d933312
## ✨ Fitur Utama

- **Splash Screen**: Halaman pembuka otomatis sebelum masuk ke halaman autentikasi.
- **Autentikasi Pengguna (Login & Register)**: Masuk menggunakan akun yang terdaftar atau mendaftarkan akun baru.
- **Eksplor Spot**: Daftar lokasi kedai kopi dan ruang baca lengkap dengan kategori, area, deskripsi, tombol lihat di peta, dan penanda kunjungan (*check-in*).
- **Peta Interaktif (OpenStreetMap)**: Menampilkan titik koordinat seluruh spot, detail kartu lokasi aktif, serta tombol menandai kunjungan langsung dari peta.
- **Sistem Lencana (Badges)**: Menghitung dan membuka lencana pencapaian secara otomatis berdasarkan lokasi yang sudah dikunjungi.
<<<<<<< HEAD
- **Tentang & Manajemen Akun**: Menampilkan informasi aplikasi, email pengguna yang sedang aktif, dan fitur *Logout*.
=======
- **Tentang & Manajemen Akun**: Menampilkan informasi aplikasi, email pengguna yang sedang aktif, *copyright*, dan fitur *Logout*.
>>>>>>> ade2d25a54746bd25f068852d5c5b22e8d933312

---

## 📍 Daftar Lokasi

| No | Nama Tempat | Kategori | Area | Lencana | Koordinat |
| :-- | :--- | :--- | :--- | :--- | :--- |
| 1 | **Kopi Sudut Braga** | Kedai Kopi | Braga, Bandung | Penjelajah Braga | `-6.9175, 107.6096` |
| 2 | **Ruang Baca Literasi** | Ruang Baca | Sumurbandung, Bandung | Kutu Buku Kota | `-6.9147, 107.6098` |
| 3 | **Matcha & Meja Kayu** | Kafe & Teh | Cihapit, Bandung | Pencinta Matcha | `-6.9068, 107.6214` |

---

<<<<<<< HEAD
=======
## 📸 Tangkapan Layar Aplikasi

Ganti `nama_file.png` di bawah dengan nama file asli di dalam folder `Screenshots`:

![Tampilan Aplikasi](Screenshots/splash screen.png)

---

>>>>>>> ade2d25a54746bd25f068852d5c5b22e8d933312
## 📦 Library yang Digunakan

- [`flutter`](https://flutter.dev/) — Framework utama pengembangan aplikasi lintas platform.
- [`provider`](https://pub.dev/packages/provider) (`^6.1.2`) — *State management* untuk mengelola status login, daftar kunjungan, lencana, dan lokasi terpilih.
- [`flutter_map`](https://pub.dev/packages/flutter_map) (`^7.0.2`) — Menampilkan peta interaktif berbasis OpenStreetMap.
- [`latlong2`](https://pub.dev/packages/latlong2) (`^0.9.1`) — Pengolahan titik koordinat *latitude* dan *longitude* pada peta.

---

## 📂 Struktur Folder

```text
jejak_kopi_ruang_baca/
├── pubspec.yaml
├── README.md
<<<<<<< HEAD
=======
├── Screenshots/
>>>>>>> ade2d25a54746bd25f068852d5c5b22e8d933312
└── lib/
    ├── main.dart                     # Entry point & konfigurasi tema aplikasi
    ├── data/
    │   └── spot_data.dart            # Model SpotItem & data dummy lokasi
    ├── services/
    │   ├── auth_service.dart         # Logika validasi login & registrasi akun
    │   └── app_state.dart            # State management (Provider) kunjungan & lencana
    └── screens/
        ├── splash_screen.dart        # Halaman pembuka (Splash)
        ├── login_screen.dart         # Halaman masuk (Login)
        ├── register_screen.dart      # Halaman pendaftaran akun (Register)
        ├── main_screen.dart          # Navigasi utama (Bottom Navigation Bar)
        ├── explore_screen.dart       # Halaman daftar & checklist spot
        ├── map_screen.dart           # Halaman peta interaktif lokasi spot
        ├── badge_screen.dart         # Halaman daftar lencana pencapaian
<<<<<<< HEAD
        └── about_screen.dart         # Halaman info aplikasi & logout

## ℹ️ About Aplikasi

**Jejak Kopi & Ruang Baca** adalah aplikasi berbasis Flutter yang dirancang untuk membantu pengguna mencatat kunjungan ke berbagai kedai kopi dan ruang baca, melihat titik lokasi pada peta interaktif berbasis OpenStreetMap, serta membuka lencana (*badge*) sesuai riwayat kunjungan.

- **Nama Aplikasi:** Jejak Kopi & Ruang Baca
- **Fitur Utama:** Autentikasi pengguna, eksplorasi spot, peta interaktif, sistem lencana, dan informasi akun/logout
- **Copyright:** Copyright by Monica_24552011249

![Tangkapan Layar Aplikasi]

(https://contoh.com/gambar-aplikasi.png)
=======
        └── about_screen.dart         # Halaman info aplikasi, copyright & logout
>>>>>>> ade2d25a54746bd25f068852d5c5b22e8d933312
