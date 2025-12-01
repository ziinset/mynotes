# Database Setup Guide - Users Table

## Overview

Sistem ini menggunakan **dual storage**:
1. **`auth.users`** (Built-in Supabase) - untuk authentication (email, password)
2. **`public.users`** (Custom table) - untuk data profil tambahan (nama, foto_profil)

## Step 1: Create Table di Supabase

### 1.1 Buka Supabase Dashboard
1. Pergi ke https://app.supabase.com
2. Login dan pilih project kamu
3. Klik **SQL Editor** di sidebar kiri

### 1.2 Run SQL Script
1. Copy semua isi file `supabase_users_table.sql`
2. Paste di SQL Editor
3. Klik **Run** atau tekan `Ctrl+Enter`

### 1.3 Verify Table Created
1. Klik **Database** > **Tables** di sidebar
2. Kamu akan lihat table **`users`** dengan columns:
   - `id_users` (UUID, Primary Key)
   - `nama` (TEXT)
   - `email` (TEXT, UNIQUE)
   - `foto_profil` (TEXT)
   - `created_at` (TIMESTAMP)
   - `updated_at` (TIMESTAMP)

## Step 2: Setup Storage untuk Foto Profil

### 2.1 Create Storage Bucket
1. Di Supabase Dashboard, klik **Storage** di sidebar
2. Klik **New bucket**
3. Nama bucket: `avatars`
4. Public bucket: **YES** (centang)
5. Klik **Create bucket**

### 2.2 Setup Storage Policies
1. Klik bucket `avatars`
2. Klik **Policies** tab
3. Klik **New policy**

**Policy 1: Allow authenticated users to upload**
```sql
CREATE POLICY "Authenticated users can upload avatars"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (bucket_id = 'avatars');
```

**Policy 2: Allow public to view avatars**
```sql
CREATE POLICY "Public can view avatars"
ON storage.objects FOR SELECT
TO public
USING (bucket_id = 'avatars');
```

**Policy 3: Allow users to update their own avatars**
```sql
CREATE POLICY "Users can update own avatars"
ON storage.objects FOR UPDATE
TO authenticated
USING (bucket_id = 'avatars' AND auth.uid()::text = (storage.foldername(name))[1]);
```

## Step 3: Verify Integration

### 3.1 Test Register
1. Buka aplikasi Flutter
2. Register user baru dengan nama
3. Cek di Supabase Dashboard:
   - **Authentication** > **Users** - ada user baru
   - **Database** > **Tables** > **users** - ada row baru dengan data yang sama

### 3.2 Test Update Profile
1. Login ke aplikasi
2. Update nama di Edit Profil
3. Cek di database - nama berubah di table `users`
4. Cek di Authentication - metadata juga berubah

### 3.3 Test Update Email
1. Update email di aplikasi
2. Cek di database - email berubah di table `users`
3. Cek di Authentication - email juga berubah

## Architecture

### Data Flow - Register
```
User Register
    ↓
AuthService.register()
    ↓
Supabase Auth (auth.users) ← Email, Password (encrypted)
    ↓
Trigger: on_auth_user_created
    ↓
Auto create row in public.users ← id_users, nama, email
    ↓
Success
```

### Data Flow - Update Profile
```
User Update Profile
    ↓
AuthService.updateProfile()
    ↓
1. Update auth.users.raw_user_meta_data ← nama
2. Update public.users ← nama
    ↓
Success
```

### Data Flow - Update Email
```
User Update Email
    ↓
AuthService.updateEmail()
    ↓
1. Update auth.users.email ← new email
2. Update public.users.email ← new email
    ↓
Success
```

### Data Flow - Update Password
```
User Update Password
    ↓
AuthService.updatePassword()
    ↓
Update auth.users.encrypted_password ← new password (encrypted)
    ↓
Success
(Password TIDAK disimpan di public.users untuk keamanan)
```

## Field Mapping

| Field | auth.users | public.users | Notes |
|-------|-----------|--------------|-------|
| ID | `id` (UUID) | `id_users` (UUID) | Primary key, linked |
| Email | `email` | `email` | Synced on update |
| Password | `encrypted_password` | ❌ TIDAK | Security - hanya di auth |
| Nama | `raw_user_meta_data.name` | `nama` | Synced on update |
| Foto Profil | `raw_user_meta_data.avatar_url` | `foto_profil` | URL dari storage |

## Security

### Row Level Security (RLS)
Table `users` sudah dilengkapi dengan RLS policies:
- ✅ User hanya bisa lihat data mereka sendiri
- ✅ User hanya bisa update data mereka sendiri
- ✅ User hanya bisa delete data mereka sendiri
- ✅ Auto-create via trigger saat register

### Password Security
- ❌ Password **TIDAK** disimpan di `public.users`
- ✅ Password hanya di `auth.users.encrypted_password` (encrypted)
- ✅ Supabase handle password hashing & encryption

## Troubleshooting

### Table tidak muncul
- Pastikan SQL script sudah di-run tanpa error
- Refresh halaman Supabase Dashboard
- Cek di SQL Editor: `SELECT * FROM public.users;`

### Trigger tidak jalan (user tidak auto-create)
- Cek trigger exists: `SELECT * FROM pg_trigger WHERE tgname = 'on_auth_user_created';`
- Manual create via code: `UserService().createUserProfile()`

### RLS error "permission denied"
- Pastikan user sudah login (authenticated)
- Cek policies di table users
- Verify `auth.uid()` match dengan `id_users`

### Storage upload gagal
- Pastikan bucket `avatars` sudah dibuat
- Pastikan bucket public
- Cek storage policies

## Next Steps

Setelah setup selesai, kamu bisa:
1. ✅ Test register & login
2. ✅ Test update profile (nama)
3. ✅ Test update email
4. ✅ Test update password
5. 🔜 Implement upload foto profil (coming next)

## Files Created

- ✅ `supabase_users_table.sql` - SQL script untuk create table
- ✅ `lib/app/data/models/user_model.dart` - User model
- ✅ `lib/services/user_service.dart` - Service untuk database operations
- ✅ `lib/services/auth_service.dart` - Updated dengan database sync
- ✅ `lib/app/modules/profil/controllers/profil_controller.dart` - Updated load from database

Semua sudah siap! Tinggal run SQL script di Supabase, lalu test aplikasinya! 🚀
