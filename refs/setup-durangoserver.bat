@echo off
====================================================================
  Durango Custom Server Setup & Launcher
  Port: 8190 (HTTP Gateway) + 8191 (TCP Game)
====================================================================

echo [Memeriksa dependensi ...]
where dotnet >nul 2>&1 || (
  echo [!] dotnet SDK tidak ditemukan.
  echo [Silakan install .NET 9 SDK dari https://dotnet.microsoft.com/download]
  pause
  exit /b 1
)

echo [Menjalankan setup netsh URL ACL untuk akses LAN ...]
echo [Ini diperlukan agar mesin lain di jaringan bisa konek ke gateway 8190]
netsh http add urlacl url=http://*:8190/ user=Everyone >nul 2>&1
if errorlevel 1 (
  echo [⚠] Gagal menambahkan URL ACL (mungkin sudah ada atau butuh admin).
  echo [Coba jalankan CMD/Powershell sebagai Administrator]
) else (
  echo [✓] URL ACL berhasil ditambahkan untuk pors 8190
)

echo.
echo [Memeriksa folder data server ...]
if not exist ./server/data/config.json (
  echo [!] config.json tidak ditemukan di ./server/data/
  echo [Salin config.json dari repository atau buat sesuaikan]
  pause
  exit /b 1
)

echo.
echo [Build server ...]
dotnet build server -c Release 2>&1 | find /i "error" >nul
if errorlevel 1 (
  echo [!] Build gagal. Lihat error di atas.
  pause
  exit /b 1
)
echo [✓] Build server sukses.

echo.
echo [=== OPSI BUILD CLIENT (opsional) ===]
echo [1] Build client game DLL dan tempatkan ke folder game/
echo [2] Lewati build client (jika sudah dibuat sebelumnya)
echo [3] Tutup opsi build client
set /p opt="Pilih opsi [1/2/3]: "

if "%opt%"=="1" (
  echo [Membuild client ...]
  dotnet build client -c Release 2>&1 | find /i "error" >nul
  if errorlevel 1 (
    echo [!] Build client gagal.
    pause
    exit /b 1
  )
  echo [✓] Build client sukses.
  powershell -NoProfile -ExecutionPolicy Bypass -File tools\build-client.ps1
  echo [✓] Client DLL dipindahkan ke folder game/
)

echo.
echo [=== MENAMPILKAN SELF-TEST ===]
echo [Menu opsi 4 dari bat lama akan menjalankan self-test]
echo [Atau jalankan manually: .\DurangoServerNx --selftest --gateway-port 8190 --game-port 8191]
echo.

echo [=== MEMULAI SEVER ===]
echo.
echo [1] Jalankan server dengan parameter default (gateway 8190, game 8191)
echo [2] Jalankan server dengan port custom
echo [3] Keluar
set /p choice="Pilih [1/2/3]: "

if "%choice%"=="1" (
  echo [Menjalankan server ...]
  .\server\DurangoServerNx.exe --gateway-port 8190 --game-port 8191
) else if "%choice%"=="2" (
  set /p gport="Gateway port [default 8190]: "
  set /p lport="Game port [default 8191]: "
  if "%gport%"=="" set gport=8190
  if "%lport%"=="" set lport=8191
  echo [Menjalankan server di gateway=%gport% game=%lport% ...]
  .\server\DurangoServerNx.exe --gateway-port %gport% --game-port %lport%
) else (
  echo [Keluar]
)

echo.
echo [====================================================================]
echo [Catatan Penting:]
echo [• Pors 8190 (HTTP) butuh URL ACL untuk akses LAN: netsh http add urlacl url=http://*:8190/ user=Everyone]
echo [• Jika ingin akses dari mesin lain, jalankan CMD sebagai Administrator sekali]
echo [• Untuk akses internal (loopback), URL ACL tidak perlu]
echo [• Gunakan menu opsi 4 (selftest) untuk verifikasi handshake game]
echo [====================================================================]