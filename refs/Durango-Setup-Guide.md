# Panduan Setup Durango Custom Server & Referensi Client

## Ringkasan

Pandu ini menjelaskan cara menyiapkan Durango Custom Server (.NET 9) dan membuat referensi konfigurasi kompatibel dengan ProjectCompy (APK patch dengan package `com.compy.project`).

Server ini porting dari kode asli NEXON ke .NET 9, mendukung port:
- **8190** — HTTP Gateway (REST API, asset bundles, administrasi)
- **8191** — TCP Game (handshake, dunia game, entitas)

## Prasyarat

1. **.NET 9 SDK** — diunduh dari https://dotnet.microsoft.com/download
2. **Akses Administrator** — untuk `netsh http add urlacl` (untuk akses LAN)
3. **Folder repository** — dari dua repo yang ada:
   - `Durango-OffServer-Client` — berisi konfigurasi client JSON
   - `Durango-CustomServer` — berisi implementasi server .NET 9

## Langkah 1: Setup URL ACL untuk Akses LAN

Agar mesin lain di jaringan lokal bisa konek ke gateway port 8190, jalankan perintah ini **sekali** sebagai Administrator:

```powershell
netsh http add urlacl url=http://*:8190/ user=Everyone
```

*Catatan*: Tanpa perintah ini, server hanya bisa diakses dari loopback (127.0.0.1). Setelah sudah ditambahkan, tidak perlu menjalankannya lagi sampai direset.

## Langkah 2: Build & Jalankan Server

### Build Server

```bash
cd /path/to/Durango-CustomServer
dotnet build server -c Release
```

Jika berhasil, binary `DurangoServerNx.exe` akan dihasilkan di `server/bin/Release/net9.0/`.

### Jalankan Server

Dari folder `Durango-CustomServer`:

```bash
# Default: gateway 8190, game 8191
.\server\DurangoServerNx.exe --gateway-port 8190 --game-port 8191

# Atau dengan parameter tambahan
.\server\DurangoServerNx.exe \
  --name "my-cluster" \
  --public-host "192.168.1.50" \
  --admins "1234567890,abcdef1234" \
  --admin-token "my-secret-token"
```

**Parameter penting:**
- `--gateway-port 8190` — port HTTP (default 8190, sesuai yang di-*patch* client)
- `--game-port 8191` — port TCP game (default 8191)
- `--public-host` — IP/host untuk frontend_address dikirim ke client (opsional, kalau kosong pakai 127.0.0.1)
- `--admins` — daftar entity ID pemenang cheat (dapat perintah cheat)
- `--admin-token` — token untuk endpoint `/health?token=...` dan `X-Admin-Token` header

### Menu Bat Lancar (Sudah Disediakan)

Ada file `Durango-CustomServer/pevint-sever.bat` yang memanggil PowerShell launcher. Atau gunakan `setup-durangoserver.bat` yang sudah dibuat di repository `refs/`.

## Langkah 3: Setup Referensi Client untuk ProjectCompy

Berikut adalah konfigurasi client yang dikonfigurasi untuk kompatibel dengan package `com.compy.project`:

### `pc-server.json`

File ini merincikan endpoint server dan port yang digunakan:

```json
{
  "version": "2.0.2",
  "gateway_port": 8190,
  "game_port": 8191,
  "host": "127.0.0.1",
  "description": "Durango Custom Server - HTTP Gateway on 8190, TCP Game on 8191",
  "admin_endpoint": "http://127.0.0.1:8190/health",
  "endpoints": {
    "knock": "http://127.0.0.1:8190/knock",
    "sessions": "http://127.0.0.1:8190/sessions",
    "entry": "http://127.0.0.1:8190/entry",
    "players": "http://127.0.0.1:8190/players",
    "accounts": "http://127.0.0.1:8190/accounts",
    "admin_who": "http://127.0.0.1:8190/admin/who"
  },
  "auth": {
    "require_token": true,
    "admin_token_env": "DURANGO_ADMIN_TOKEN",
    "description": "Gunakan ?token=... atau header X-Admin-Token untuk endpoint admin"
  },
  "ports_require_lan": {
    "gateway_8190": {
      "description": "HTTP Gateway port - butuh netsh http add urlacl url=http://*:8190/ user=Everyone untuk akses LAN",
      "require_admin": true,
      "admin_note": "Jalankan CMD/Powershell sebagai Administrator sekali untuk akses jaringan luar loopback"
    },
    "game_8191": {
      "description": "TCP Game port - standar untuk koneksi game aktif",
      "require_admin": false
    }
  }
}
```

### `pc-launcher.json`

File konfigurasi launcher untuk menunjuk ke server kustom:

```json
{
  "version": "2.0.2",
  "launcher_url": "https://github.com/SoloCode228/Durango-OffServer-Client/releases/download/android-launcher-v1.0.0/DurangoLauncher.exe",
  "launcher_sha256": "099c964ae15869ff516c33ac5fb94d7299180a369044e475925f1ed57631a3ea",
  "launcher_size": 48884222,
  "application_id": "com.compy.project",
  "client_version": "5.2.1",
  "min_sdk": 26,
  "architecture": "arm64-v8a",
  "server_configuration": {
    "gateway_port": 8190,
    "game_port": 8191,
    "use_custom_server": true,
    "custom_server_host": "10.0.0.1"  // Ganti dengan IP komputer server
  },
  "authentication": {
    "account_key_format": "alphanumeric_with_underscore",
    "example_key": "compy-local-dev",
    "description": "Gunakan account_id yang sesuai format saat login melalui /sessions"
  },
  "features": {
    "asset_bundles": true,
    "admin_api": true,
    "server_list": false,
    "custom_server_discovery": true
  }
}
```

## Langkah 4: Verifikasi dengan Self-Test

Setelah server jalan, uji handshake game dengan:

```bash
# Dari folder Durango-CustomServer
.\server\DurangoServerNx.exe --selftest --gateway-port 8190 --game-port 8191
```

Atau dari menu bat:
1. Jalankan server
2. Pilih opsi **4 (selftest)** dari bat `pevint-sever.bat`
3. Atau langsung dari `SelfTest.cs` yang memproses:
   - POST `/sessions` dengan `account_id=selftest-local`
   - TCP connect ke port 8191
   - Kirim `GetClock` → `Auth` (EntityId + SessionToken + ClientVersion "5.2.1")
   - Terima `Welcome` → `Ready` → `OK`
   - Kirim `SetChunk` → terima `Chunk`

Jika semua checkpoint lewat, artinya handshake game berfungsi dengan benar.

## Langkah 5: Patching Client APK (untuk ProjectCompy)

ProjectCompy menggunakan package `com.compy.project`. Untuk menghubungkannya ke server kustom:

1. **Asset Bundle Index** — Server `/knock` merespons `assetbundle_index_url` dan `assetbundle_url_root`. Client akan mengambil index dari sana. Pastikan folder `assetbundles-android/` diisi bundle Android yang valid.

2. **Frontend Addresses** — Dari `/entry`, client menerima `frontend_addresses` berformat `IP:PORT` (port 8191 TCP). Pastikan `PublicHost` di-set di Program.cs jika ingin client konek dari luar loopback.

3. **Account Key** — Saat login via `/sessions`, kirim `account_id` dalam format alphanumeric + underscore. Contoh: `compy-local-dev`. Gak ada validasi ketat selama `MinClientVersion` tidak dibatasi.

4. **Version Compatibility** — Client versi 5.2.1 (seperti di `android.json`). Pastikan `MinClientVersion` di server tidak membatasi versi yang lebih lama, atau atur sesuai kebutuhan.

5. **Asset Bundle Path** — Gunakan `--url-prefix /p8190` jika server jalan di port lain agar literal "8190" di-client diparse dengan benar. Lihat `Program.cs` case `--url-prefix` untuk detail.

## Ringkasan Port & Konfigurasi

| Fungsi | Port | Akses | Catatan |
|--------|------|-------|---------|
| HTTP Gateway | 8190 | Butuh `netsh http add urlacl url=http://*:8190/ user=Everyone` untuk LAN | Base URL untuk `/knock`, `/sessions`, `/entry`, `/players`, asset bundles |
| TCP Game | 8191 | Loopback default, LAN dengan URL ACL | Koneksi langsung, handshake protocol |
| Admin API | 8190 | Butuh `?token=` atau `X-Admin-Token` | `/health`, `/admin/*` endpoints |

## Troubleshooting

### "Wildcard bind denied, falling back to loopback"
Artinya URL ACL belum aktif atau salah. Jalankan ulang sebagai Administrator:
```powershell
netsh http add urlacl url=http://*:8190/ user=Everyone
```

### Client gagal konek (timeout/tidak bisa join)
1. Pastikan server sudah build dan jalan
2. Cek apakah `PublicHost` sudah diset (lihat `Gateway.Start()` di `Host.cs`)
3. Pastikan firewall tidak memblokir port 8190/8191
4. Cek `frontend_addresses` dari respons `/entry` sudah benar

### "No account key" di `/sessions`
Pastikan POST body mengandung `account_id` dan formatnya valid (alphanumeric + underscore). Gunakan contoh `"compy-local-dev"`.

### Versi client tidak kompatibel
Atur `--min-client-version` di parameter server, atau biarkan null (default) untuk menerima semua versi.

---

**Catatan Pendidikan**: Panduan ini dibuat untuk tujuan edukasi dan pengembangan fan project. Durango: Wild Lands adalah properitas NEXON Korea Corporation. Proyek ini tidak bermarkud dengan NEXON dan dibuat untuk tujuan pengembangan dan pelestarian.