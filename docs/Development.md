# Development Guide

Panduan ini ditujukan bagi developer yang ingin berkontribusi dalam repository **HealthSelf AI Mobile**.

## Code Style & Linter
- Linter bawaan dari Flutter (`flutter_lints`) diaktifkan secara default.
- Gunakan `flutter analyze` secara rutin dan pastikan **Tidak ada issue** sebelum membuat commit.
- Gunakan *trailing commas* secara konsisten agar format kode lebih rapi saat menjalankan `flutter format`.

## State Management
- Gunakan **Riverpod** v2 (`@riverpod` generator atau Notifier standar).
- Jika ada *async data*, HANYA gunakan `AsyncValue`. 
- Pisahkan logika dari Widget. Simpan di dalam `Notifier` atau `AsyncNotifier`.

## Git Workflow
- `main` adalah branch produksi (Production-ready).
- Fitur baru harus dikerjakan dalam branch `feature/<nama-fitur>`.
- Bugfix harus dikerjakan dalam branch `bugfix/<nama-bug>`.

## Menjalankan Aplikasi tanpa Internet (Offline Mode)
Karena sistem cache (LocalCacheService) sudah terintegrasi, fitur yang sudah diload sebelumnya (seperti Daftar Artikel atau History Mood) akan tetap muncul meskipun internet dimatikan. Data baru akan otomatis disinkronisasi ketika koneksi kembali tersedia.
