# myapp

Boilerplate Flutter production-ready dengan clean architecture (feature-first), `flutter_bloc` untuk state management, dan DI berbasis `RepositoryProvider`/`BlocProvider` (tanpa `get_it`/service locator).

## Requirements

- [FVM](https://fvm.app/) sudah terpasang
- Flutter **3.27.3** (dikelola lewat FVM — lihat `.fvmrc`)

Project ini **wajib** dijalankan lewat FVM. Semua perintah `flutter`/`dart` harus di-prefix `fvm`.

## Setup

```bash
# 1. Pastikan FVM memakai versi Flutter yang benar (sudah di-pin di .fvmrc)
fvm use 3.27.3

# 2. Salin konfigurasi environment
cp .env.example .env
# lalu sesuaikan BASE_URL bila perlu

# 3. Install dependencies
fvm flutter pub get
```

## Menjalankan aplikasi

```bash
fvm flutter run
```

## Verifikasi

```bash
fvm flutter analyze
fvm flutter test
```

## Struktur folder

Feature-first / clean architecture. Setiap fitur dipisah menjadi maksimal 3 layer (`data`, `domain`, `presentation`); fitur yang baru berupa UI cukup punya `presentation`.

```
lib/
├── core/
│   ├── constants/    # AppConstants (base URL dari .env, timeout), ApiEndpoints
│   ├── network/      # ApiClient (wrapper Dio), DownloadService, LoggingInterceptor
│   ├── error/        # Exception (data layer) & Failure (domain/presentation layer)
│   ├── theme/        # AppTheme (light/dark), AppColors (palet YADEA), ThemeCubit
│   ├── router/       # AppRouter (go_router) + RouteNames
│   ├── utils/        # AppLogger, DateFormatter, preference keys
│   └── widgets/      # Widget generik lintas fitur (AppButton, ErrorView, dll)
├── features/
│   ├── onboarding/
│   │   └── presentation/   # A1 · Selamat datang (WelcomePage)
│   ├── auth/
│   │   └── presentation/
│   │       ├── pages/            # A2–A7 registrasi & masuk, R1–R5 lupa password
│   │       ├── widgets/          # Komponen form auth (AuthScaffold, AuthTextField, OtpInput, form motor, dll)
│   │       └── auth_dummy_data.dart  # Data contoh sampai layar disambungkan ke API
│   ├── charging/
│   │   └── presentation/
│   │       ├── pages/            # B1 Beranda, B2-0 Scan QR, B2-1 Kode manual, B2 Mulai sesi,
│   │       │                     # B3 Sesi berjalan, B3c Sesi selesai, B19 Riwayat
│   │       ├── widgets/          # Bottom nav, pill, kartu gelap, tabel ringkasan, sheet B3a
│   │       └── charging_dummy_data.dart
│   ├── account/
│   │   └── presentation/
│   │       ├── pages/            # B5 Akun, B6 Ubah profil, B7 Ganti password, B15 Detail motor,
│   │       │                     # B16 Lepas motor, B18 Motor dilepas, B20 Perangkat,
│   │       │                     # A10 Daftar VIN bekas
│   │       ├── widgets/          # Baris & grup akun, kartu motor, sheet B8 keluar & B17 unlink ditolak
│   │       └── account_dummy_data.dart
│   ├── membership/
│   │   └── presentation/
│   │       ├── pages/            # B11 Notifikasi
│   │       ├── widgets/          # Banner status membership (B9, B10, B13, B14)
│   │       └── membership_dummy_data.dart  # MembershipStatus + profil & notifikasi contoh
│   └── download_test/
│       └── presentation/   # Halaman uji DownloadService
└── main.dart
```

Layar auth, charging, akun dan membership saat ini masih **UI statis dengan data dummy** (diambil dari mockup YADEA EV Charging) — belum ada bloc, repository, maupun panggilan API. Layar charging dan akun memakai ulang widget umum dari `auth/presentation/widgets` (`AuthScaffold`, tombol, teks/link).

### Alur dependency

```
presentation → domain ← data
```

`domain` adalah pure Dart dan tidak bergantung pada `data` maupun `presentation` (dependency inversion): `domain` mendefinisikan entity, usecase, dan repository abstract; `data` mengimplementasikan repository tersebut; `presentation` hanya bergantung pada `domain`.

Saat menambah fitur yang memanggil API, gunakan susunan berikut:

```
features/<fitur>/
├── data/
│   ├── models/          # <Nama>Model (fromJson/toJson)
│   ├── datasources/     # <Nama>RemoteDataSource (panggil ApiClient)
│   └── repositories/    # <Nama>RepositoryImpl (map Exception -> Failure)
├── domain/
│   ├── entities/        # Entity pure Dart
│   ├── repositories/    # Repository abstract
│   └── usecases/        # Satu kelas per aksi (mis. GetX, SubmitY)
└── presentation/
    ├── bloc/            # Bloc, Event, State
    ├── pages/
    └── widgets/
```

## Dependency Injection

**Tidak memakai `get_it`.** DI dilakukan murni dengan widget bawaan `flutter_bloc`/`provider`:

- `MultiRepositoryProvider` di `main.dart` menyediakan singleton aplikasi (`ApiClient`, `DownloadService`). Data source dan repository fitur baru didaftarkan di sini juga, dengan tipe interface abstract-nya, dan masing-masing dibangun lewat `context.read<...>()` dari provider di atasnya.
- Bloc dibuat di level halaman lewat `BlocProvider`, dengan usecase yang dibangun dari `context.read<Repository>()`.
- `ThemeCubit` (persist tema lewat `shared_preferences`) disediakan sebagai `BlocProvider` di root, menerima `SharedPreferences` lewat constructor yang sudah di-`await` di `main()`.

## State management & error handling

`flutter_bloc` dengan pemisahan event/state/bloc. Alur error dua tingkat:

1. `ApiClient` menerjemahkan setiap `DioException` menjadi exception data layer (`core/error/exceptions.dart`).
2. Repository impl menangkap exception tersebut lalu **melempar** `Failure` domain (`core/error/failures.dart`) — tidak memakai tipe Either/Result.
3. Bloc menangkap `Failure` dan emit satu kelas state dengan enum status (`loading` / `success` / `error`) plus `errorMessage`, lewat `copyWith`.

## Networking

- **Dio**, dibungkus `ApiClient` (`lib/core/network/api_client.dart`) yang reusable untuk semua fitur. Data source wajib lewat `ApiClient`, jangan memakai Dio langsung.
- Base URL terpusat lewat `AppConstants.baseUrl`, dibaca dari `.env` (`flutter_dotenv`); path endpoint dikumpulkan di `ApiEndpoints`.
- Error handling lengkap: `NetworkException` (tidak ada koneksi), `ApiTimeoutException` (timeout), `ServerException` (status non-2xx), `ParsingException` (body tidak bisa di-decode).
- `DownloadService` memakai exception dan `LoggingInterceptor` yang sama; file disimpan ke folder Downloads, dengan fallback ke folder dokumen aplikasi.

## Routing

`go_router` dengan satu `GoRouter` statis di `core/router/app_router.dart`. Nama route ada di `RouteNames` — navigasi pakai `context.pushNamed(RouteNames.x)` / `goNamed`. Semua navigasi dicatat lewat `AppLogger.routing`.

| Path | Layar |
|---|---|
| `/` | A1 · Selamat datang |
| `/register` | A2 · Registrasi akun |
| `/register/verify` | A3 · Verifikasi OTP email |
| `/register/motor` | A4 · Daftar motor (VIN) |
| `/register/status` | A5 · Status pendaftaran |
| `/login` | A6 · Masuk |
| `/login/locked` | A7 · Masuk — akun terkunci |
| `/forgot-password` | R1 · Lupa password |
| `/forgot-password/sent` | R2 · Cek email |
| `/reset-password` | R3 · Buat password baru |
| `/reset-password/success` | R4 · Password berhasil diubah |
| `/reset-password/invalid` | R5 · Tautan tidak berlaku |
| `/home` | B1 · Beranda member. `?status=expiring30` → B9 (H-30), `expiring7` → B10 (H-7), `expired` → B13, `suspended` → B14 |
| `/history` | B19 · Riwayat sesi |
| `/notifications` | B11 · Notifikasi (dari ikon lonceng di Beranda) |
| `/charging/scan` | B2-0 · Scan QR |
| `/charging/code` | B2-1 · Ketik kode titik |
| `/charging/start` | B2 · Konfirmasi & mulai sesi |
| `/charging/session` | B3 · Sesi berjalan (+ sheet B3a konfirmasi hentikan) |
| `/charging/finished` | B3c · Sesi selesai |
| `/account` | B5 · Akun & profil (+ sheet B8 konfirmasi keluar). `?status=expiring30`/`expiring7` → B12 |
| `/account/edit` | B6 · Ubah profil |
| `/account/password` | B7 · Ganti password |
| `/account/motor` | B15 · Detail motor |
| `/account/motor/add` | A4 · Tambah motor dari Akun (tanpa "Langkah 3 dari 3" & "Lewati") |
| `/account/motor/unlink` | B16 · Konfirmasi lepas motor (+ sheet B17 ditolak karena sesi aktif) |
| `/account/motor/unlinked` | B18 · Motor dilepas (UNLINKED) |
| `/account/motor/used` | A10 · Pemilik baru daftarkan VIN bekas |
| `/account/devices` | B20 · Perangkat terdaftar |
| `/download-test` | Uji `DownloadService` |

Setelah masuk / selesai registrasi, aplikasi menuju `/home`. Untuk halaman detail, kirim entity lewat `extra` (navigasi dengan objeknya, bukan hanya id).

## Theming

- `AppTheme.light` / `AppTheme.dark` (Material 3, `ColorScheme.fromSeed`), mode tema disimpan lewat `ThemeCubit` + `shared_preferences`. Saat ini belum ada tombol untuk mengganti tema di UI.
- `AppColors` (`core/theme/app_colors.dart`) berisi palet YADEA Charge dari mockup dan dipakai oleh layar onboarding, auth, charging & akun.

## Environment variables

Salin `.env.example` menjadi `.env` sebelum menjalankan aplikasi:

```
BASE_URL=https://jsonplaceholder.typicode.com
```

`.env` di-*gitignore*-kan agar konfigurasi lokal/rahasia tidak ter-commit; `.env.example` menjadi acuan untuk developer lain.

## Target platform

- Android `minSdk` 21
- iOS deployment target 12.0
- Null-safety aktif (Dart SDK `^3.6.1`, sesuai Flutter 3.27.3)
