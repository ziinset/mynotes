# Fix: Update Email Gagal

## Error yang Muncul
```
Error: Email address 'xxx@gmail.com' is invalid
```

## Penyebab
Supabase memerlukan **"Secure email change"** yang mengharuskan konfirmasi dari email lama dan email baru. Untuk development, fitur ini bisa di-disable.

## Solusi Cepat (Development)

### Langkah 1: Buka Supabase Dashboard
1. Pergi ke https://app.supabase.com
2. Login dan pilih project kamu
3. Klik **Authentication** di sidebar kiri
4. Klik **Settings** (atau **Providers**)

### Langkah 2: Scroll ke Bagian "Email"
Cari bagian yang ada tulisan **"Email"** dengan icon email

### Langkah 3: Disable "Secure email change"
Kamu akan lihat beberapa toggle:
- ✅ **Enable Email provider** (biarkan ON)
- ❌ **Secure email change** (MATIKAN ini)
- ❌ **Secure password change** (biarkan sesuai kebutuhan)

**Yang perlu di-DISABLE:**
```
Secure email change
Users will be required to confirm any email change on both
the old email address and new email address. If disabled,
only the new email is required to confirm.
```

### Langkah 4: Save Changes
Klik tombol **"Save"** di kanan atas

### Langkah 5: Test Update Email
1. Buka aplikasi
2. Login
3. Buka Profil > Email
4. Ubah email ke email baru
5. Klik Simpan
6. Seharusnya berhasil!

---

## Alternatif: Pakai Secure Email Change (Production)

Kalau kamu mau pakai "Secure email change" (recommended untuk production):

### Flow yang Harus Diimplementasi:

1. **User request update email**
   - User input email baru
   - Klik simpan

2. **Supabase kirim email konfirmasi**
   - Email ke alamat LAMA: "Konfirmasi perubahan email"
   - Email ke alamat BARU: "Konfirmasi email baru"

3. **User konfirmasi kedua email**
   - Klik link di email lama
   - Klik link di email baru

4. **Email berhasil diupdate**
   - Setelah kedua email dikonfirmasi
   - User bisa login dengan email baru

### Update Code untuk Handle Ini:

```dart
// Di EditEmailController
Future<void> saveEmail() async {
  try {
    await _authService.updateEmail(email);

    Get.snackbar(
      'Cek Email',
      'Kami telah mengirim email konfirmasi ke email lama dan baru. '
      'Silakan cek kedua email dan klik link konfirmasi.',
      backgroundColor: Colors.orange,
      colorText: Colors.white,
      duration: const Duration(seconds: 7),
    );

    Get.back();
  } catch (e) {
    // Handle error
  }
}
```

---

## Troubleshooting

### Error: "Email address is invalid"
✅ **Solusi:** Disable "Secure email change" di Supabase Dashboard

### Error: "Email sudah digunakan"
✅ **Solusi:** Email sudah terdaftar oleh user lain, gunakan email yang berbeda

### Error: "Email tidak ada perubahan"
✅ **Solusi:** Kamu mencoba update dengan email yang sama, tidak perlu update

### Update berhasil tapi email tidak berubah
✅ **Solusi:**
- Jika "Secure email change" aktif, cek email untuk konfirmasi
- Logout dan login lagi
- Restart aplikasi

---

## Rekomendasi

### Untuk Development:
- ❌ Disable "Enable email confirmations"
- ❌ Disable "Secure email change"
- ✅ Fokus ke development fitur

### Untuk Production:
- ✅ Enable "Enable email confirmations"
- ✅ Enable "Secure email change"
- ✅ Implement email confirmation flow
- ✅ Test dengan email real

---

## Summary

**Quick Fix:**
1. Buka Supabase Dashboard
2. Authentication > Settings
3. Disable "Secure email change"
4. Save
5. Test lagi!

Setelah disable, update email harusnya langsung bisa jalan tanpa perlu konfirmasi email! 🚀
