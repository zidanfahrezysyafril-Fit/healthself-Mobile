# Deployment Guide (HealthSelf Mobile)

Dokumen ini berisi panduan teknis yang ringkas untuk melakukan pengemasan kompilasi (_Build_) kode *Front-end Flutter* agar siap didistribusikan ke Pengguna Akhir (Google Play Store maupun perangkat _testing_).

---

## 1. Persiapan Pra-Build (Pre-flight Checks)
Sebelum Anda mem-_build_ aplikasi ke dalam _Binary_, wajib dipastikan bahwa:
- **Environment API Benar**: Buka `api_constants.dart` dan ubah `baseUrl` menjadi IP Publik / Domain Production VPS Anda (bukan _localhost_ atau `192.168.x.x`).
- **Ikon dan Nama Aplikasi**: Jika ingin mengubah nama dan Ikon App, perbarui file konfigurasi di folder `android/app/src/main/res` (atau gunakan pustaka `flutter_launcher_icons`).
- **Clean Project**: Sangat disarankan membersihkan tembolok (_cache_) kerangka _build_ sistem untuk menghindari _bug_.
  ```bash
  flutter clean
  flutter pub get
  ```

---

## 2. Membuat APK untuk Testing/UAT (Android Package Kit)
APK sangat ideal jika Anda ingin menyebarkan aplikasi ke grup internal (*Quality Assurance* atau *Alpha Tester*) secara manual (tanpa lewat Play Store).

Jalankan perintah berikut di *root directory* proyek:
```bash
flutter build apk --release
```

- **Lokasi Output**: `build/app/outputs/flutter-apk/app-release.apk`.
- **Sifat**: File berukuran agak besar (karena menampung arsitektur ARM32, ARM64, dan X86). Ini dikenal sebagai _Fat APK_. File inilah yang Anda bagikan secara *offline* ke klien.

---

## 3. Membuat App Bundle untuk Produksi (Google Play Store)
Google secara wajib mengharuskan format **Android App Bundle (.aab)** bagi seluruh rilis baru. Format ini dijamin memperkecil ukuran _download_ pengguna karena Google akan meracik APK secara cerdas (*Dynamic Delivery*).

Jalankan perintah ini:
```bash
flutter build appbundle
```

- **Lokasi Output**: `build/app/outputs/bundle/release/app-release.aab`.
- **Tindak Lanjut**: File `.aab` ini **tidak bisa diinstal secara manual ke HP Android**. Anda harus mem-_upload_ file ini ke dalam dasbor _Google Play Console_.

---

## 4. [Opsional] Menandatangani Aplikasi (Key Signing)
Secara bawaan (*default*), Flutter menggunakan kunci _debug_ untuk `app-release.aab`. Jika Anda berniat merilis sungguhan ke Play Store Publik:

1. Buat **Keystore** (.jks) menggunakan alat `keytool` Java.
2. Buat file konfig `key.properties` di dalam folder `android/`.
3. Tautkan di `android/app/build.gradle` pada blok `signingConfigs`.
4. Barulah jalankan `flutter build appbundle`. 

*(Untuk detil penuhnya, silakan merujuk ke panduan resmi [Flutter Deployment Android](https://docs.flutter.dev/deployment/android)).*
