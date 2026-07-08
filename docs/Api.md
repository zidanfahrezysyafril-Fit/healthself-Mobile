# API Documentation

Saat ini aplikasi terhubung dengan simulasi API (Mocking via `dio_mock_interceptor` atau menggunakan respon statis lokal) karena server backend Laravel asli belum tersedia atau sedang tahap pengembangan.

## Base URL
`http://localhost:8000/api` (Placeholder)

## Endpoints

### Auth
- `POST /login` : Authentikasi dan mendapatkan Token.
- `POST /register` : Mendaftarkan user baru.
- `POST /logout` : Menghapus session.

### Articles
- `GET /articles` : Mengambil daftar artikel (mendukung pagination, search, category).
- `GET /articles/{slug}` : Mengambil detail artikel berdasarkan Slug.

### Moods
- `GET /moods` : Riwayat mood user.
- `POST /moods` : Menyimpan data mood harian.

### Profile
- `GET /profile` : Mengambil data profile pengguna yang login.
- `PUT /profile` : Memperbarui data pengguna.

## Request Headers
Setiap request yang membutuhkan authentikasi perlu mengirimkan:
```http
Authorization: Bearer <access_token>
Accept: application/json
```
