# Backend Authentication Guide

## Setup Supabase

Backend authentication sudah terintegrasi dengan Supabase. Credentials sudah dikonfigurasi di `lib/main.dart`.

## Fitur yang Tersedia

### 1. AuthService (`lib/services/auth_service.dart`)

Service ini menyediakan semua fungsi authentication:

- **register()** - Daftar user baru dengan email & password
- **login()** - Login dengan email & password
- **logout()** - Logout user
- **resetPassword()** - Reset password via email
- **updateProfile()** - Update data profil user
- **currentUser** - Get user yang sedang login
- **isLoggedIn** - Cek apakah user sudah login

### 2. Login Module

**Controller:** `lib/app/modules/login/controllers/login_controller.dart`
**View:** `lib/app/modules/login/views/login_view.dart`

Fitur:
- Form login dengan email & password
- Validasi input
- Loading state
- Toggle show/hide password
- Navigate ke register page
- Auto redirect ke home setelah login berhasil

### 3. Register Module

**Controller:** `lib/app/modules/register/controllers/register_controller.dart`
**View:** `lib/app/modules/register/views/register_view.dart`

Fitur:
- Form register dengan nama (opsional), email, password, dan konfirmasi password
- Validasi input (email, password minimal 8 karakter, password match)
- Loading state
- Toggle show/hide password
- Navigate ke login page
- Auto redirect ke login setelah register berhasil

### 4. Profil Module

**Controller:** `lib/app/modules/profil/controllers/profil_controller.dart`

Fitur:
- Load data user (nama & email)
- Logout functionality

## Cara Menggunakan

### Login
```dart
// Di controller
await controller.login();

// Atau manual
final authService = AuthService();
await authService.login(
  email: 'user@example.com',
  password: 'password123',
);
```

### Register
```dart
// Di controller
await controller.register();

// Atau manual
final authService = AuthService();
await authService.register(
  email: 'user@example.com',
  password: 'password123',
  name: 'John Doe', // opsional
);
```

### Logout
```dart
// Di profil controller
await controller.logout();

// Atau manual
final authService = AuthService();
await authService.logout();
```

### Cek User Login
```dart
final authService = AuthService();

// Cek apakah user sudah login
if (authService.isLoggedIn) {
  print('User sudah login');
}

// Get data user
final user = authService.currentUser;
print('Email: ${user?.email}');
print('Nama: ${user?.userMetadata?['name']}');
```

## Setup di Supabase Dashboard

1. Buka [Supabase Dashboard](https://app.supabase.com)
2. Pilih project kamu
3. Ke menu **Authentication** > **Providers**
4. Enable **Email** provider
5. (Opsional) Konfigurasi email templates untuk reset password

## Error Handling

Semua fungsi authentication sudah dilengkapi dengan try-catch dan menampilkan snackbar untuk error message.

Error umum:
- `Invalid login credentials` - Email atau password salah
- `User already registered` - Email sudah terdaftar
- `Password should be at least 8 characters` - Password kurang dari 8 karakter

## Tips

1. **Email Confirmation**: Secara default Supabase memerlukan email confirmation. Untuk development, kamu bisa disable di Supabase Dashboard > Authentication > Settings > Email Auth > Disable "Enable email confirmations"

2. **Password Reset**: Untuk menggunakan fitur reset password, pastikan email templates sudah dikonfigurasi di Supabase Dashboard

3. **User Metadata**: Data tambahan seperti nama disimpan di `user.userMetadata`. Kamu bisa menambahkan field lain sesuai kebutuhan.

### 5. Edit Profil Module

**Controller:** `lib/app/modules/profil/controllers/edit_profil_controller.dart`
**View:** `lib/app/modules/profil/views/edit_profil_view.dart`

Fitur:
- Edit nama user
- Load data user dari Supabase
- Validasi input
- Loading state
- Auto refresh profil setelah update

### 6. Edit Email Module

**Controller:** `lib/app/modules/profil/controllers/edit_email_controller.dart`
**View:** `lib/app/modules/profil/views/edit_email_view.dart`

Fitur:
- Edit email user
- Load email saat ini dari Supabase
- Validasi email format
- Check email tidak berubah
- Loading state
- Email confirmation (jika diaktifkan di Supabase)

### 7. Ubah Password Module

**Controller:** `lib/app/modules/profil/controllers/ubah_password_controller.dart`
**View:** `lib/app/modules/profil/views/ubah_password_view.dart`

Fitur:
- Ubah password user
- Verifikasi password lama
- Validasi password baru (minimal 8 karakter)
- Validasi konfirmasi password
- Check password baru tidak sama dengan password lama
- Toggle show/hide password
- Loading state

## Cara Menggunakan (Lanjutan)

### Update Profil (Nama)
```dart
// Di edit profil controller
await controller.saveProfile();

// Atau manual
final authService = AuthService();
await authService.updateProfile(name: 'John Doe');
```

### Update Email
```dart
// Di edit email controller
await controller.saveEmail();

// Atau manual
final authService = AuthService();
await authService.updateEmail('newemail@example.com');
```

### Update Password
```dart
// Di ubah password controller
await controller.savePassword();

// Atau manual
final authService = AuthService();

// Verify old password first
final isValid = await authService.verifyPassword('oldpassword');
if (isValid) {
  await authService.updatePassword('newpassword');
}
```

## Next Steps

Kamu bisa extend AuthService dengan fitur tambahan seperti:
- OAuth login (Google, Apple, dll)
- Phone authentication
- Magic link login
- Upload profile picture
- Delete account
