# Architecture

Aplikasi ini dibangun menggunakan pola **Clean Architecture** berlapis untuk memisahkan logika bisnis dari UI dan data source. Framework yang digunakan adalah **Flutter** dan **Riverpod** untuk State Management.

## Layer (Lapisan)
Aplikasi dibagi menjadi beberapa layer utama dalam setiap foldernya:

### 1. Presentation
Berisi UI, View, Widget, dan State Provider (Riverpod).
- `screens/`: Halaman utama dari sebuah fitur.
- `widgets/`: Komponen kecil yang dapat digunakan ulang dalam fitur.
- `providers/`: State management file (Notifier, State, Provider).

### 2. Domain
Berisi entitas bisnis inti dan UseCase (aturan logika bisnis).
- `entities/`: Objek murni Dart yang mendeskripsikan model bisnis (tanpa logic framework).
- `repositories/`: Interface kontrak (abstract class) untuk akses data.
- `usecases/`: Logika aksi spesifik, seperti `GetArticlesUseCase`.

### 3. Data
Berisi implementasi konkret dari layer Domain.
- `models/`: Objek serializable yang mem-parsing data dari JSON atau sumber lainnya.
- `datasources/`: Source of truth (Remote: API, Local: SQLite/SharedPreferences).
- `repositories/`: Implementasi (RepositoryImpl) dari interface domain. 

## Aturan
- **Presentation** HANYA boleh berkomunikasi dengan **Provider/UseCase** atau **Repository**.
- **Domain** TIDAK BOLEH mengetahui tentang **Data** atau **Presentation** (Independence).
- **Data** mengambil Entity dari Domain dan mentransformasikannya menjadi Model.
