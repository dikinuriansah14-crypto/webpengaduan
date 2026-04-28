# TODO - Perbaikan untuk Production Hosting

## Langkah-langkah:
1. [x] Perbaiki `backend/main.go`:
   - [x] Port dari environment variable `PORT`
   - [x] Static file path menggunakan embed/absolut
   - [x] Perbaiki CORS (AllowCredentials + AllowOrigins)
   - [x] Lokasi SQLite dari environment variable
2. [x] Perbaiki `backend/handlers.go`:
   - [x] JWT Secret dari environment variable
3. [x] Buat `Dockerfile` untuk deployment
4. [x] Buat `.env.example` sebagai dokumentasi
5. [x] Build test berhasil


