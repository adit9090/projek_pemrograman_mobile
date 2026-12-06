# UTS Pemrograman Mobile

Project Flutter untuk demonstrasi Soal 2 sampai Soal 5.

## Menjalankan project
1. Ekstrak ZIP.
2. Buka folder `uts_pemrograman_mobile` di VS Code atau Android Studio.
3. Pastikan Flutter SDK sudah terpasang.
4. Buka terminal pada folder project, lalu jalankan:

```bash
flutter pub get
flutter run
```

## Isi project
- `lib/models/mahasiswa.dart`: class Mahasiswa, named constructor, dan method tampilInfo().
- `lib/pages/profile_page.dart`: kartu profil dengan CircleAvatar dan tombol Lihat Detail.
- `lib/pages/counter_page.dart`: counter dengan StatefulWidget dan setState().
- `lib/pages/navigation_page.dart`: navigasi menggunakan Navigator.push() dan Navigator.pop().

Catatan:
- Data profil di dalam aplikasi menggunakan data contoh mahasiswa. Periksa kembali nama dan NIM sebelum dikumpulkan.
- Foto profil menggunakan ikon placeholder di dalam CircleAvatar; dapat diganti dengan foto sendiri jika diperlukan.
- Folder `android/`, `ios/`, dan file platform lain dibuat oleh Flutter saat project dibuat dengan `flutter create`.
