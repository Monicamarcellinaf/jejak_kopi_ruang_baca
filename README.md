# ☕ Jejak Kopi & Ruang Baca

Aplikasi mobile & web berbasis **Flutter** untuk mencatat kunjungan ke kedai kopi, ruang baca, dan kafe di Bandung, melihat titik lokasi pada peta interaktif, serta mengumpulkan lencana (*badge*) eksplorasi.

---

## 🔍 Detail Aplikasi

**Jejak Kopi & Ruang Baca** adalah aplikasi pencatat perjalanan dan eksplorasi tempat nongkrong yang tenang, estetik, dan produktif—khususnya kedai kopi, ruang baca, serta kafe di area Bandung. Aplikasi ini dirancang untuk membantu pengguna mendokumentasikan setiap tempat yang pernah dikunjungi sekaligus mengubah pengalaman jalan-jalan atau belajar/bekerja di luar rumah menjadi catatan progres yang terstruktur dan menyenangkan.

Melalui aplikasi ini, pengguna tidak hanya melihat daftar tempat secara statis, tetapi juga dapat menelusuri posisi geografis tiap spot melalui peta interaktif, menandai kunjungan (*check-in*) saat sudah menyambangi lokasi tersebut, serta membuka berbagai lencana pencapaian sesuai jejak kunjungan yang berhasil dikumpulkan. Setiap perubahan status kunjungan dan perolehan lencana dikelola secara terpusat dan reaktif sehingga tampilan daftar spot, peta, maupun halaman lencana selalu selaras.

- **Tujuan & Pengalaman Pengguna:** Memberikan ruang catatan digital yang praktis bagi pencinta kopi, pembaca, maupun pelajar/pekerja yang suka berpindah spot, dengan alur yang runtut mulai dari pembukaan aplikasi, masuk/daftar akun, eksplorasi tempat, hingga manajemen akun.
- **Alur Penggunaan:** Dimulai dari **Splash Screen**, dilanjutkan ke **Login** atau **Register**, lalu masuk ke menu utama yang mencakup **Eksplor Spot**, **Peta Interaktif**, **Lencana**, dan **About Aplikasi** (lengkap dengan informasi akun aktif, *copyright*, dan tombol *Logout*).
- **Mekanisme Kunjungan & Lencana:** Setiap lokasi memiliki informasi kategori, area, koordinat, dan lencana khusus; menandai kunjungan akan langsung memperbarui progres eksplorasi dan membuka lencana terkait.
- **Integrasi Peta & Manajemen State:** Memanfaatkan `flutter_map` dan `latlong2` untuk visualisasi titik koordinat pada peta OpenStreetMap serta `provider` untuk menjaga konsistensi status aplikasi selama sesi berlangsung.

---

## ℹ️ About Aplikasi

**Jejak Kopi & Ruang Baca** adalah aplikasi berbasis Flutter yang dirancang untuk membantu pengguna mencatat kunjungan ke berbagai kedai kopi dan ruang baca, melihat titik lokasi pada peta interaktif berbasis OpenStreetMap, serta membuka lencana (*badge*) sesuai riwayat kunjungan.

- **Nama Aplikasi:** Jejak Kopi & Ruang Baca
- **Fitur Utama:** Autentikasi pengguna, eksplorasi spot, peta interaktif, sistem lencana, dan informasi akun/logout
- **Copyright:** Copyright by Monica_24552011249

---

## ✨ Fitur Utama

- **Splash Screen**: Halaman pembuka otomatis sebelum masuk ke halaman autentikasi.
- **Autentikasi Pengguna (Login & Register)**: Masuk menggunakan akun yang terdaftar atau mendaftarkan akun baru.
- **Eksplor Spot**: Daftar lokasi kedai kopi dan ruang baca lengkap dengan kategori, area, deskripsi, tombol lihat di peta, dan penanda kunjungan (*check-in*).
- **Peta Interaktif (OpenStreetMap)**: Menampilkan titik koordinat seluruh spot, detail kartu lokasi aktif, serta tombol menandai kunjungan langsung dari peta.
- **Sistem Lencana (Badges)**: Menghitung dan membuka lencana pencapaian secara otomatis berdasarkan lokasi yang sudah dikunjungi.
- **Tentang & Manajemen Akun**: Menampilkan informasi aplikasi, email pengguna yang sedang aktif, *copyright*, dan fitur *Logout*.

---

## 📍 Daftar Lokasi

| No | Nama Tempat | Kategori | Area | Lencana | Koordinat |
| :-- | :--- | :--- | :--- | :--- | :--- |
| 1 | **Kopi Sudut Braga** | Kedai Kopi | Braga, Bandung | Penjelajah Braga | `-6.9175, 107.6096` |
| 2 | **Ruang Baca Literasi** | Ruang Baca | Sumurbandung, Bandung | Kutu Buku Kota | `-6.9147, 107.6098` |
| 3 | **Matcha & Meja Kayu** | Kafe & Teh | Cihapit, Bandung | Pencinta Matcha | `-6.9068, 107.6214` |

---

## 📸 Tangkapan Layar Aplikasi

### 1. Splash Screen
![Splash Screen](Screenshots/splash%20screen.png)

### 2. Halaman Login
![Halaman Login](Screenshots/Login.png)

### 3. Halaman Register
![Halaman Register](Screenshots/Register.png)

### 4. Halaman Eksplor Spot
![Halaman Eksplor Spot](Screenshots/Eksplor.png)

### 5. Detail / Progres Eksplor Spot
![Detail Progres Eksplor Spot](Screenshots/Eksplor%202.png)

### 6. Halaman Peta Interaktif
![Halaman Peta Interaktif](Screenshots/Peta.png)

### 7. Detail Lokasi di Peta (Kopi Sudut Braga)
![Detail Lokasi Kopi Sudut Braga di Peta](Screenshots/Peta%20Kopi%20sudut%20Braga.png)

### 8. Halaman Lencana
![Halaman Lencana](Screenshots/lencana.png)

### 9. Halaman About Aplikasi
![Halaman About Aplikasi](Screenshots/About.png)

---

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
├── Screenshots/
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
        └── about_screen.dart         # Halaman info aplikasi, copyright & logout
