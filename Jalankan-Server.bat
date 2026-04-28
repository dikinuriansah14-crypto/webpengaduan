@echo off
cd backend
start "Server Go - Pengaduan Sekolah" go run main.go handlers.go
timeout /t 3 /nobreak
start http://localhost:8081/frontend/
