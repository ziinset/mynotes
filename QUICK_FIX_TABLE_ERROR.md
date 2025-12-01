# Quick Fix: Table Users Error

## Error yang Muncul
```
Terjadi kesalahan: Gagal update profil:
PostgrestException(message: Cannot coerce the result to a single JSON object,
code: PGRST116, details: The result contains 0 rows, hint: null)
```

## Penyebab
Table `users` belum dibuat di Supabase ATAU user yang login belum punya row di table users.

## Solusi 1: Run SQL Script (Recommended)

### Langkah-langkah:
1. **Buka Supabase Dashboard**: https://app.supabase.com
2. **Klik SQL Editor** di sidebar kiri
3. **Copy semua isi file `supabase_users_table.sql`**
4. **Paste di SQL Editor**
5. **Klik Run** atau tekan `Ctrl+Enter`
6. **Verify**: Klik Database > Tables, lihat table `users` sudah ada

### Setelah Run SQL:
1. **Logout dari aplikasi**
2. **Login lagi**
3. **Table akan otomatis terisi via trigger**
4. **Test update profile lagi**

## Solusi 2: Code Sudah Auto-Fix

Aku udah update code untuk handle case ini:

### Yang Sudah Diperbaiki:
1. ✅ **Auto-create profile** jika belum ada di database
2. ✅ **Sync dari auth.users** ke database otomatis
3. ✅ **Fallback ke auth.users** jika database error
4. ✅ **No more crash** - graceful error handling

### Cara Kerja Sekarang:
```
Load Profile
    ↓
Cek database → Tidak ada?
    ↓
Auto-create dari auth.users
    ↓
Success!
```

## Solusi 3: Manual Sync (Jika Masih Error)

Kalau masih error setelah run SQL, bisa manual sync:

### Option A: Logout & Login Lagi
1. Logout dari aplikasi
2. Login lagi
3. Profile akan auto-create

### Option B: Register User Baru
1. Register user baru
2. Profile akan auto-create via trigger
3. Test dengan user baru

## Verify Table Exists

### Cara Cek Table Sudah Ada:
1. Buka Supabase Dashboard
2. Klik **Database** > **Tables**
3. Lihat table **`users`** di list
4. Klik table users
5. Lihat columns: `id_users`, `nama`, `email`, `foto_profil`

### Cara Cek Data Sudah Ada:
1. Di table users, klik **View data**
2. Lihat apakah ada row dengan email kamu
3. Kalau kosong, logout & login lagi

## Test Setelah Fix

### Test 1: Load Profile
1. Buka halaman profil
2. Lihat nama dan email muncul
3. ✅ Success jika data muncul

### Test 2: Update Profile
1. Klik "Informasi Pribadi"
2. Ubah nama
3. Klik Simpan
4. ✅ Success jika tidak ada error

### Test 3: Verify Database
1. Buka Supabase Dashboard
2. Database > Tables > users
3. Lihat data berubah
4. ✅ Success jika nama berubah di database

## Troubleshooting

### Error: "relation 'users' does not exist"
❌ **Problem**: Table belum dibuat
✅ **Solution**: Run SQL script di Supabase

### Error: "The result contains 0 rows"
❌ **Problem**: User belum ada di table
✅ **Solution**: Logout & login lagi (auto-create)

### Error: "permission denied for table users"
❌ **Problem**: RLS policies belum dibuat
✅ **Solution**: Run SQL script lengkap (include policies)

### Data tidak muncul di profil
❌ **Problem**: Database kosong atau error
✅ **Solution**: Code sudah fallback ke auth.users, data tetap muncul

## Summary

**Sekarang aplikasi akan:**
1. ✅ Coba load dari database
2. ✅ Kalau tidak ada, auto-create dari auth.users
3. ✅ Kalau error, fallback ke auth.users
4. ✅ Tidak akan crash lagi

**Yang perlu kamu lakukan:**
1. ✅ Run SQL script di Supabase (sekali aja)
2. ✅ Logout & login lagi
3. ✅ Test update profile

Done! 🚀
