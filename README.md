<div align="center">
  <img src="https://raw.githubusercontent.com/username/repo/main/assets/logo.png" alt="Apotek App Logo" width="150"/>
  <h1>Apotek App UI</h1>
  <p>
    Prototipe antarmuka pengguna (UI) untuk aplikasi Apotek modern yang dibangun dengan Flutter.
  </p>
  
  <a href="https://flutter.dev/">
    <img src="https://img.shields.io/badge/Made%20with-Flutter-02569B.svg?style=for-the-badge&logo=flutter&logoColor=white" alt="Made with Flutter">
  </a>
  <a href="https://opensource.org/licenses/MIT">
    <img src="https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge" alt="License: MIT">
  </a>
  <a href="https://github.com/username/repo/stargazers">
    <img src="https://img.shields.io/github/stars/username/repo?style=for-the-badge&logo=github&color=ffca28" alt="GitHub stars">
  </a>

</div>

<br>

Aplikasi ini adalah implementasi UI untuk sebuah apotek online, menampilkan halaman-halaman penting seperti beranda, daftar produk, keranjang belanja, dan profil pengguna. Proyek ini dibuat untuk menunjukkan bagaimana Flutter dapat digunakan untuk membangun antarmuka yang bersih, responsif, dan menarik.

## 📸 Tampilan Aplikasi

| Beranda | Halaman Produk |
| :---: | :---: |
| _ganti dengan URL screenshot beranda Anda_ | _ganti dengan URL screenshot produk Anda_ |
| **Keranjang Belanja** | **Profil Pengguna** |
| _ganti dengan URL screenshot keranjang Anda_ | _ganti dengan URL screenshot profil Anda_ |

> **Tips:** Untuk mendapatkan URL gambar, unggah screenshot Anda ke folder di repositori GitHub Anda (misalnya, buat folder `screenshots`), lalu klik pada gambar dan salin alamat gambarnya.

## ✨ Fitur Utama

<details>
<summary><strong>🏠 Beranda Dinamis</strong></summary>

- **Sapaan Personal**: Menyapa pengguna dengan nama mereka.
- **Pencarian Cepat**: Kolom pencarian untuk menemukan produk dengan mudah.
- **Banner Promosi**: Area untuk menampilkan promosi atau informasi penting.
- **Navigasi Kategori**: Ikon interaktif untuk menavigasi ke kategori produk seperti "Rekomendasi Obat", "Vitamin", dan "Alat Medis".
- **Produk Populer**: Tampilan *horizontal scroll* untuk produk-produk yang paling sering dicari.
  
  *Sumber: `lib/Screen/home_screen.dart`*
</details>

<details>
<summary><strong>💊 Katalog Produk Lengkap</strong></summary>

- **Tampilan Grid**: Semua produk ditampilkan dalam format grid 2 kolom yang rapi dan mudah dilihat.
- **Kartu Produk Informatif**: Setiap produk ditampilkan dengan gambar, nama, dan harga yang diformat dalam Rupiah.
- **Data Produk**: Menggunakan model data terstruktur untuk mengelola informasi produk.
  
  *Sumber: `lib/Screen/product_screen.dart`*
</details>

<details>
<summary><strong>🛒 Keranjang Belanja Interaktif</strong></summary>

- **Manajemen Kuantitas**: Pengguna dapat menambah atau mengurangi jumlah item langsung dari keranjang.
- **Ringkasan Total**: Total harga diperbarui secara otomatis saat kuantitas diubah.
- **Tombol Checkout**: Tombol yang jelas untuk melanjutkan ke proses pembayaran.
- **Tampilan Kosong**: Pesan informatif ditampilkan jika keranjang masih kosong.
  
  *Sumber: `lib/Screen/cart_screen.dart`*
</details>

<details>
<summary><strong>👤 Halaman Profil Pengguna</strong></summary>

- **Informasi Akun**: Menampilkan foto, nama, dan email pengguna.
- **Menu Navigasi**: Menyediakan akses mudah ke fitur-fitur seperti 'Edit Profil', 'Alamat Pengiriman', 'Pengaturan', dan 'Pusat Bantuan'.
- **Tombol Keluar**: Opsi untuk keluar dari akun dengan aman.
  
  *Sumber: `lib/Screen/profile_screen.dart`*
</details>

## 🛠️ Teknologi & Arsitektur

Proyek ini dibangun dengan:
- **Flutter** & **Dart**
- **intl package**: Untuk format mata uang (Rupiah).
- **Arsitektur UI**: Memisahkan logika UI ke dalam `screens`, `widgets`, dan `models` untuk keterbacaan dan pemeliharaan kode yang lebih baik.

### Struktur Proyek
```
lib/
├── main.dart                 # Titik awal aplikasi dan navigasi utama
├── models/
│   └── product_model.dart    # Struktur data untuk semua produk
├── screen/                   # Halaman-halaman utama aplikasi
│   ├── home_screen.dart
│   ├── product_screen.dart
│   ├── cart_screen.dart
│   └── profile_screen.dart
└── widget/                   # Komponen UI yang dapat digunakan kembali
    ├── product_card.dart
    └── category_card.dart
```

## 🚀 Memulai Proyek

Ikuti langkah-langkah di bawah ini untuk menjalankan proyek ini secara lokal.

**Prasyarat:**
- Pastikan [Flutter SDK](https://flutter.dev/docs/get-started/install) sudah terinstal.

**Instalasi & Menjalankan:**

1. **Clone repositori ini:**
   ```sh
   git clone [https://github.com/username/nama-repo.git](https://github.com/username/nama-repo.git)
   ```
2. **Masuk ke direktori proyek:**
   ```sh
   cd nama-repo
   ```
3. **Instal dependensi:**
   ```sh
   flutter pub get
   ```
4. **Jalankan aplikasi:**
   ```sh
   flutter run
   ```
   Aplikasi akan berjalan di emulator atau perangkat yang terhubung.

## 🤝 Berkontribusi

Kontribusi Anda sangat kami hargai! Jika Anda ingin berkontribusi, silakan *fork* repositori ini dan buat *pull request* dengan perubahan yang Anda usulkan.

1.  Fork repositori ini.
2.  Buat branch baru (`git checkout -b fitur/FiturBaru`).
3.  Lakukan perubahan dan commit (`git commit -m 'Menambahkan FiturBaru'`).
4.  Push ke branch Anda (`git push origin fitur/FiturBaru`).
5.  Buka *Pull Request*.

## 📄 Lisensi

Proyek ini dilisensikan di bawah Lisensi MIT. Lihat file `LICENSE` untuk detail lebih lanjut.

---
_Readme ini dibuat berdasarkan analisis kode sumber proyek._
