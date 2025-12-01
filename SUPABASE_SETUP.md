# Setup Supabase untuk Development

## Masalah: Registrasi Gagal dengan Error "Failed to fetch"

Error ini terjadi karena Supabase memerlukan email confirmation secara default. Untuk development, kita bisa disable fitur ini.

## Solusi: Disable Email Confirmation

### Langkah-langkah:

1. **Buka Supabase Dashboard**
   - Pergi ke https://app.supabase.com
   - Login dan pilih project kamu

2. **Masuk ke Authentication Settings**
   - Klik menu **Authentication** di sidebar kiri
   - Klik **Settings** (atau **Providers**)

3. **Disable Email Confirmation**
   - Scroll ke bawah sampai ketemu bagian **Email Auth**
   - Cari opsi **"Enable email confirmations"**
   - **MATIKAN/DISABLE** toggle ini
   - Klik **Save** untuk menyimpan perubahan

4. **Test Registrasi Lagi**
   - Sekarang coba register lagi di aplikasi
   - Seharusnya sudah bisa tanpa perlu konfirmasi email

## Alternatif: Pakai Email Confirmation (Production)

Kalau kamu mau pakai email confirmation (recommended untuk production):

1. **Enable Email Confirmation** di Supabase Dashboard
2. **Setup Email Templates**:
   - Di Supabase Dashboard > Authentication > Email Templates
   - Customize template "Confirm signup"

3. **Update Flow di Aplikasi**:
   - Setelah register, kasih pesan ke user untuk cek email
   - User klik link konfirmasi di email
   - Setelah konfirmasi, baru bisa login

## Troubleshooting

### Error: "Failed to fetch"
- Pastikan internet connection stabil
- Cek apakah Supabase URL dan Anon Key sudah benar di `lib/main.dart`
- Disable email confirmation seperti langkah di atas

### Error: "Email not confirmed"
- User belum konfirmasi email
- Disable email confirmation untuk development
- Atau minta user cek inbox email untuk konfirmasi

### Error: "Invalid login credentials"
- Email atau password salah
- Pastikan user sudah register terlebih dahulu
- Cek apakah password minimal 8 karakter

### Error: "User already registered"
- Email sudah terdaftar
- Coba login dengan email tersebut
- Atau gunakan email lain untuk register

## Tips Development

1. **Gunakan Email Testing**: Untuk development, bisa pakai email testing seperti:
   - Mailinator (mailinator.com)
   - Temp Mail (temp-mail.org)
   - Atau buat email khusus untuk testing

2. **Check Supabase Logs**:
   - Di Supabase Dashboard > Logs
   - Bisa lihat semua request dan error yang terjadi

3. **Test di Browser**:
   - Buka Supabase Dashboard > Authentication > Users
   - Bisa lihat semua user yang sudah register
   - Bisa manual delete user untuk testing

## Setup untuk Update Email

### Masalah: Update Email Gagal dengan Error "Email address is invalid"

Error ini terjadi karena Supabase memerlukan "Secure email change" yang harus dikonfirmasi dari email lama dan baru.

### Solusi: Disable "Secure email change"

1. **Buka Supabase Dashboard** > Authentication > Settings
2. **Scroll ke bagian "Email Auth"**
3. **Cari "Secure email change"**
4. **MATIKAN/DISABLE** toggle ini
5. **Save** perubahan

Setelah di-disable, user bisa langsung update email tanpa perlu konfirmasi dari email lama.

**Catatan untuk Production:**
- Untuk production, sebaiknya "Secure email change" tetap aktif untuk keamanan
- User akan diminta konfirmasi dari email lama dan email baru
- Update flow di aplikasi untuk handle email confirmation

## Current Configuration

**Supabase URL**: `https://ifmlsoxixzciyyodmzcn.supabase.co`

**Status**:
- Email confirmation perlu di-disable untuk development
- Secure email change perlu di-disable untuk update email
