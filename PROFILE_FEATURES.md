# Profile Features - Quick Reference

## Fitur yang Sudah Tersedia

### 1. Edit Profil (Nama)
**Path:** `/edit-profil`

**Fungsi:**
- User bisa mengubah nama mereka
- Data disimpan di Supabase user metadata
- Auto refresh profil setelah update

**Cara Pakai:**
```dart
// Navigate dari profil
Get.toNamed(Routes.EDIT_PROFIL);
```

**Backend:**
- Menggunakan `AuthService.updateProfile(name: 'New Name')`
- Data disimpan di `user.userMetadata['name']`

---

### 2. Edit Email
**Path:** `/edit-email`

**Fungsi:**
- User bisa mengubah email mereka
- Validasi format email
- Check apakah email sudah digunakan
- Email confirmation (jika diaktifkan di Supabase)

**Cara Pakai:**
```dart
// Navigate dari profil
Get.toNamed(Routes.EDIT_EMAIL);
```

**Backend:**
- Menggunakan `AuthService.updateEmail('new@email.com')`
- Supabase akan kirim email konfirmasi jika fitur email confirmation aktif

**Catatan:**
- Jika email confirmation aktif, user perlu konfirmasi email baru
- Email lama tetap aktif sampai email baru dikonfirmasi

---

### 3. Ubah Password
**Path:** `/ubah-password`

**Fungsi:**
- User bisa mengubah password mereka
- Verifikasi password lama
- Validasi password baru (minimal 8 karakter)
- Konfirmasi password baru

**Cara Pakai:**
```dart
// Navigate dari profil
Get.toNamed(Routes.UBAH_PASSWORD);
```

**Backend:**
- Menggunakan `AuthService.verifyPassword()` untuk cek password lama
- Menggunakan `AuthService.updatePassword()` untuk update password baru

**Validasi:**
- Password lama harus benar
- Password baru minimal 8 karakter
- Password baru harus sama dengan konfirmasi
- Password baru tidak boleh sama dengan password lama

---

## Error Handling

Semua fitur sudah dilengkapi dengan error handling:

### Edit Profil
- ❌ Nama kosong
- ✅ Update berhasil

### Edit Email
- ❌ Email kosong
- ❌ Format email tidak valid
- ❌ Email sudah digunakan
- ❌ Email tidak berubah
- ✅ Update berhasil (cek email untuk konfirmasi)

### Ubah Password
- ❌ Password lama kosong
- ❌ Password lama salah
- ❌ Password baru kosong
- ❌ Password baru kurang dari 8 karakter
- ❌ Konfirmasi password tidak sama
- ❌ Password baru sama dengan password lama
- ✅ Update berhasil

---

## Loading States

Semua fitur memiliki loading state:
- Button disabled saat loading
- Tampil loading indicator
- Prevent multiple submissions

---

## Integration dengan Profil Page

Setelah update berhasil, data profil akan otomatis refresh:

```dart
// Di controller
if (Get.isRegistered<ProfilController>()) {
  Get.find<ProfilController>().loadUserData();
}
```

---

## Testing

### Test Edit Profil
1. Login ke aplikasi
2. Buka halaman profil
3. Klik "Informasi Pribadi"
4. Ubah nama
5. Klik "Simpan"
6. Cek apakah nama berubah di profil page

### Test Edit Email
1. Login ke aplikasi
2. Buka halaman profil
3. Klik "Email"
4. Ubah email
5. Klik "Simpan"
6. Cek email baru untuk konfirmasi (jika email confirmation aktif)

### Test Ubah Password
1. Login ke aplikasi
2. Buka halaman profil
3. Klik "Ubah kata Sandi"
4. Masukkan password lama
5. Masukkan password baru (minimal 8 karakter)
6. Konfirmasi password baru
7. Klik "Simpan"
8. Logout dan login dengan password baru

---

## Troubleshooting

### Edit Profil tidak update
- Cek koneksi internet
- Cek apakah user masih login
- Cek Supabase logs

### Edit Email gagal
- Pastikan format email valid
- Cek apakah email sudah digunakan user lain
- Cek email confirmation settings di Supabase

### Ubah Password gagal
- Pastikan password lama benar
- Pastikan password baru minimal 8 karakter
- Pastikan konfirmasi password sama
- Cek apakah user masih login

### Data tidak refresh
- Pastikan ProfilController sudah registered
- Cek method `loadUserData()` dipanggil
- Restart aplikasi jika perlu
