# Feature: settings

Folder ini menangani logika dan UI untuk fitur $feat. Menggunakan prinsip Clean Architecture / Feature-First.

## Struktur Folder:
- **data**: Data layer. Berisi implementasi Repository, Datasources (Remote/Local API), dan Models (DTO yang extends Entity).
- **domain**: Business logic layer. Berisi Entities (objek inti), Repositories (abstract class), dan Usecases.
- **presentation**: UI layer. Berisi Screens (halaman), Widgets (komponen UI spesifik fitur ini), dan Providers (Riverpod State Management).
