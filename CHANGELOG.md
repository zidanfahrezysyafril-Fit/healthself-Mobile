# Changelog

Semua perubahan yang tercatat dalam proyek **HealthSelf Mobile** ini terbagi menjadi _Sprint_ integrasi.

## [1.0.0] - Production Ready (Sprint I10)
**Added:**
- `README.md`, `CHANGELOG.md`, `API_INTEGRATION_GUIDE.md`, dan `DEPLOYMENT_GUIDE.md`.
- Persiapan Build APK dan App Bundle.

## [0.9.0] - Optimization (Sprint I9)
**Added:**
- `RetryInterceptor` untuk otomatis memuat ulang panggilan API apabila terjadi kegagalan (*Connection Timeout*).
- Menambahkan layar State Kosong (*Empty State*) UI yang ramah secara visual.

**Changed:**
- Migrasi *NetworkImage* standar ke _CachedNetworkImage_ di Dashboard dan Artikel untuk menghemat Bandwidth.
- Membersihkan jejak Memory (Menghancurkan `ScrollController` dan `TextEditingController` melalui _dispose_).

## [0.8.0] - Profile (Sprint I8)
**Added:**
- Pembuatan Integrasi UI dan State `Profile` langsung ke Backend Laravel.
- Dukungan *Upload Avatar* tersimulasi, Edit *Profile* dengan formulir nama dan email (Inline Dialog).
- Dukungan ganti *password* dengan validasi tersembunyi.
- Dukungan proses *Logout* penuh dari aplikasi hingga penghapusan token.

## [0.7.0] - Mood Tracker (Sprint I7)
**Added:**
- Penarikan riwayat Mood Harian.
- Pengiriman dan Pembuatan Mood baru (`POST /api/moods`).
- Diagram Grafik Mood menggunakan _FL Chart_.
- Refresh Dashboard tersinkronisasi bila terjadi perubahan data _Mood_.

## [0.6.0] - Article (Sprint I6)
**Added:**
- Pengambilan seluruh berita artikel (Kesehatan mental) dari backend.
- Menambahkan _Pagination_, Kategori Dinamis, Fitur Pencarian.
- Dukungan Markah (*Bookmark*) dan *Share* (Sistem UI lokal).

## [0.5.0] - AI Chat (Sprint I5)
**Added:**
- Interaksi asisten AI terintegrasi Laravel RAG (*Retrieval Augmented Generation*).
- Fitur Pengetikan (*Typing Indicator*).
- Dukungan Markdown Renderer otomatis untuk respon bot.
- Dukungan Auto Scroll ke ujung percakapan.

## [0.4.0] - Dashboard (Sprint I4)
**Added:**
- Fitur halaman `HomeScreen`.
- Menarik *Daily Quote*, Statistik *Mood* Hari Ini, dan *Latest Article*.
- Animasi _Skeleton Loading_ (_Shimmer_).

## [0.3.0] - Authentication (Sprint I3)
**Added:**
- Implementasi fungsional `Login`, `Register`, dan `Get Profile (me)` terhadap JWT Token.
- Mekanisme perlindungan _Secure Storage_.
- Umpan Balik UI untuk Loading dan Validasi Error.

## [0.2.0] - Network Layer (Sprint I2)
**Added:**
- `ApiClient` dan konfigurasi interceptor *Dio*.
- Dukungan *Network Timeout* dan Manajemen Token terisolasi (*Dependency Injection*).

## [0.1.0] - API Contract (Sprint I1)
**Added:**
- Rancangan `API_DOCUMENTATION.md` dan struktur kerangka awal proyek (*Clean Architecture Layout*).
