# HealthSelf AI Mobile

HealthSelf AI Mobile adalah aplikasi pendamping kesejahteraan mental (*mental wellness*) yang mengintegrasikan layanan dari sistem backend HealthSelf. Aplikasi ini dirancang menggunakan arsitektur modern Flutter yang mengusung prinsip **Clean Architecture** dan dikelola oleh **Riverpod** sebagai *State Management*.

Aplikasi ini mendemonstrasikan integrasi lengkap mulai dari sistem autentikasi JWT, antarmuka _Dashboard_ yang adaptif, pencarian Artikel yang responsif, *Mood Tracker* untuk riwayat emosional, Chat AI cerdas dengan _typing indicator_, hingga pengaturan profil.

## ✨ Fitur Utama
1. **Autentikasi Aman**: Login, Registrasi, Logout, dan Pengaturan Sesi dengan JWT via Secure Storage.
2. **Dashboard Cerdas**: Ringkasan Quote, Mood, dan Artikel terbaru.
3. **AI Chat (RAG)**: Ngobrol dengan _HealthSelf AI_ yang dilengkapi _typing indicator_, _auto-scroll_, dan saran (*suggestion chips*).
4. **Artikel & Edukasi**: Pencarian cepat *(Debounced Search)*, Kategori, dan Daftar Artikel dengan teknik *pagination*.
5. **Mood Tracker**: Pelacakan emosional harian beserta representasi Grafiknya (*Fl Chart*).
6. **Manajemen Profil**: Pengeditan profil *inline*, ganti kata sandi, dan simulasi penggantian avatar.

## 🛠 Teknologi Utama
- **Flutter** & **Dart**
- **Riverpod**: *State Management* reaktif dan *Dependency Injection*.
- **Dio**: HTTP Client dengan dukungan intersep khusus (Otentikasi & Otomatis *Retry*).
- **GoRouter**: Manajemen rute aplikasi (Navigasi Berbasis URL).
- **Flutter Secure Storage**: Penyimpanan *Bearer Token* terenkripsi (Standar Keamanan Tingkat Tinggi).
- **CachedNetworkImage**: Penghematan _bandwidth_ dan manajemen memori.
- **Shimmer**: Animasi *skeleton loading* yang elegan.

## 🚀 Cara Menjalankan Aplikasi Secara Lokal

### Prasyarat
- Flutter SDK (Versi stabil terbaru yang direkomendasikan).
- Mesin Backend (Laravel) HealthSelf telah berjalan (Silakan konfigurasi URL pada `api_constants.dart`).

### Langkah-langkah
1. **Kloning Repositori**:
   ```bash
   git clone <URL_REPOSITORI>
   cd healthself_mobile
   ```

2. **Instalasi Dependensi**:
   ```bash
   flutter pub get
   ```

3. **Konfigurasi URL Backend**:
   Buka file `lib/core/network/api_constants.dart` dan sesuaikan IP dengan *local IP* backend Anda.
   ```dart
   static const String baseUrl = 'http://YOUR_LOCAL_IP:8000'; 
   ```

4. **Jalankan Aplikasi**:
   ```bash
   flutter run
   ```

## 📜 Struktur Kode Singkat (Clean Architecture)
Struktur di dalam `lib/` dipisahkan secara modular:
- `core/`: Ekosistem Jaringan (Dio, Interceptor), _Theme_, dan Konstanta.
- `shared/`: *Widget* Global yang dapat digunakan berulang (seperti *Input* dan Tombol Utama).
- `features/`: Modul bisnis utama (`auth`, `home`, `article`, `ai_chat`, `mood`, `profile`). 
  - Masing-masing fitur menaati pola Layer: `data/` (Model, Repositori Internal), `domain/` (Entitas, _Use Cases_), `presentation/` (Provider Riverpod, Screen, Widget UI).
