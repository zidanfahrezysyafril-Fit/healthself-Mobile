# API Integration Guide

Dokumen ini memetakan bagaimana sistem Flutter HealthSelf berkomunikasi dengan backend Laravel. Lapisan jaringan telah dirancang dengan menggunakan pustaka **Dio**, dengan fokus pada keamanan (JWT), keandalan, dan efisiensi memori.

---

## 1. Konfigurasi Dasar (`ApiConstants`)
Konfigurasi jaringan *(Base URL dan Timeout)* dikelola terpusat di `lib/core/network/api_constants.dart`.

```dart
static const String baseUrl = 'http://YOUR_API_IP:8000';
static const int connectTimeout = 15000;
static const int receiveTimeout = 15000;
```

---

## 2. Struktur _Dio_ & _Interceptor_
Kita tidak menggunakan `http` standar, melainkan **Dio** agar mendapatkan kekuatan intersepsi global.

### A. API Interceptor (`api_interceptor.dart`)
- **Tugas Utama**: Membaca _Token Bearer JWT_ tersimpan di _Secure Storage_ dan menyuntikkannya secara otomatis ke setiap `Header` HTTP `Authorization` untuk proses permintaan.
- **Standarisasi**: Menerima respons berformat `ApiResponse<T>` yang seragam (JSON dengan _wrapper_ `success`, `message`, `data`).

### B. Retry Interceptor (`retry_interceptor.dart`)
- **Tugas Utama**: Menyelamatkan koneksi di kala buruk. Apabila API mengembalikan error berupa `ConnectionTimeout`, `ReceiveTimeout`, atau `SocketException`, interceptor otomatis me-_retry_ pengiriman ulang secara pasif maksimal **3x**.

---

## 3. Peta Endpoint API Utama

Berikut ringkasan Endpoint Backend Laravel yang telah digabungkan ke Repositori Front-End:

### Modul Autentikasi
- **POST** `/api/auth/login`: Menerbitkan token akses rahasia (JWT).
- **POST** `/api/auth/register`: Mendaftar pengguna baru.
- **POST** `/api/auth/logout`: Menghancurkan token pengguna saat ini (Blacklisting).

### Modul Pengguna / Profil
- **GET** `/api/profile`: Menarik Biodata Utama + Kalkulasi Statistik Harian.
- **PUT** `/api/profile`: Mengganti nama dan email.
- **POST** `/api/profile/change-password`: Mereset kata sandi.
- **POST** `/api/profile/avatar`: Mengubah ID Avatar (*Mock Simulation*).

### Modul Artikel
- **GET** `/api/articles`: Menarik List Artikel secara *Pagination* dan mendukung kueri pencarian `?search=` serta kategori `?category=`.
- **GET** `/api/articles/{slug}`: Mengambil detail *markdown* lengkap berita.

### Modul Mood
- **GET** `/api/moods`: Menarik sejarah jejak emosi bulan/minggu ini.
- **POST** `/api/moods`: Melempar `stress_level`, `sleep_hours`, emoji, dan daftar kegiatan ke _database_.
- **GET** `/api/moods/statistics`: Kalkulasi *Aggregate* emosi spesifik diolah dari Backend.

### Modul AI Chat (RAG)
- **POST** `/api/chat`: Mengirim string kueri pertanyaan manusia, diproses oleh LLM (_Retrieval Augmented Generation_) yang membalas dalam format _Markdown_.
- **GET** `/api/chat/history`: Mengingat jejak masa lalu percakapan *(Sesi Bot)*.

---

## 4. Cara Menangani Error (Exception)

1. Semua respons dari Server akan selalu dilempar sebagai eksepsi internal jika kode HTTP > `299`.
2. Model **ApiResponse** akan melempar nilai string _error_ asli milik Laravel agar bisa ditangkap (`catch`) di dalam UI.
3. Tampilan layar (*Screen*) umumnya menangani *error state* melalui Riverpod:
   ```dart
   if (state is ArticleError) {
      // Show Error UI Icon + Error String!
   }
   ```
