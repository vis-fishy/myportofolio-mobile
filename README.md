# Nama Project

![CI](https://github.com/vis-fishy/myportofolio-mobile/actions/workflows/main.yml/badge.svg)

## Setup dan Verifikasi Integrasi

### Prasyarat

- Flutter SDK yang mendukung Dart `^3.13.7` (lihat `pubspec.yaml`).
- Emulator Android, perangkat Android dengan USB debugging, atau Chrome.
- Akses internet untuk menghubungi API yang sudah di-deploy.

### Menjalankan aplikasi

Dari root repository aplikasi mobile:

```bash
git clone https://github.com/vis-fishy/myportofolio-mobile.git
cd myportofolio_mobile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d chrome --dart-define=API_BASE_URL=https://elvis-sestomi-myportofolio.pws.cs.ui.ac.id
```

Untuk menjalankan di Android, ganti `chrome` dengan device ID dari `flutter devices`:

```bash
flutter run -d <DEVICE_ID> --dart-define=API_BASE_URL=https://elvis-sestomi-myportofolio.pws.cs.ui.ac.id
```

### Backend dan endpoint

- Repository backend Django: [vis-fishy/myportofolio](https://github.com/vis-fishy/myportofolio)
- Base URL API deployment: [https://elvis-sestomi-myportofolio.pws.cs.ui.ac.id](https://elvis-sestomi-myportofolio.pws.cs.ui.ac.id)
- Prefix API: `/api/v1/`
- Daftar project: `/api/v1/projects/`
- Daftar sertifikasi: `/api/v1/certifications/`
- Token login: `/api/v1/auth/token/`
- Logout: `/api/v1/auth/logout/`

### Verifikasi end-to-end

1. Jalankan aplikasi dengan `API_BASE_URL` deployment di atas. Pastikan daftar project dan sertifikasi berhasil dimuat.
2. Login menggunakan akun yang disediakan untuk pemeriksaan. Operasi yang memerlukan autentikasi mengirim token melalui header `Authorization: Token <token>`.
3. Jika akun memiliki izin untuk membuat data, tambahkan project atau sertifikasi dari aplikasi, lalu muat ulang daftar untuk memastikan data tersimpan melalui API.
4. Buka base URL atau endpoint daftar di browser untuk memeriksa apakah host deployment dapat dijangkau. Login dan pembuatan data memerlukan request dengan metode dan payload API yang sesuai.

Kredensial akun uji tidak dicantumkan di README; kirimkan email kepada pengelola backend.

### AI Disclosure
saya menggunakan Codex yang terintegrasi dengan vscode (gpt-6-luna). saya menggunakannya dalam aspek mencari cara untuk mengassign custom color untuk beberapa button, ada beberapa layout yang murni dari percobaan saya, dapat di check pada git diff.

### Tugas 7

1. widget tree adalah struktur hierarki widget yang menunjukkan bagaimana setiap widget menjadi parent atau child dari widget lainnya untuk membentuk tampilan dan struktur aplikasi Flutter. Hubungan parent-child ini menentukan bagaimana widget disusun dan bagaimana informasi atau konfigurasi dapat diteruskan melalui struktur aplikasi.
2. MaterialApp berfungsi sebagai kerangka utama aplikasi Flutter berbasis Material,Scaffold menyediakan struktur dasar halaman, AppBar digunakan untuk menampilkan bilah atas yang berisi judul aplikasi, Text digunakan untuk menampilkan teks, Padding berfungsi memberikan jarak di sekeliling widget, Column digunakan untuk menyusun  widget secara vertikal, Row digunakan untuk menyusun beberapa widget secara horizontal, SizedBox digunakan untuk memberikan jarak dengan ukuran tertentu antar-widget, Center digunakan untuk menempatkan widget anak di tengah area yang tersedia, GridView.count digunakan untuk menampilkan tombol-tombol dalam struktur grid, Card digunakan untuk membungkus informasi profil dalam bentuk kartu, Container digunakan sebagai pembungkus konten, InkWell digunakan untuk membuat area tombol dapat ditekan serta memberikan efek visual ketika terjadi interaksi, Icon digunakan untuk menampilkan ikon, SnackBar digunakan untuk menampilkan pesan singkat kepada pengguna setelah tombol ditekan.
3. MaterialApp berfungsi sebagai kerangka utama aplikasi Flutter berbasis Material Design. Agar seluruh bagian aplikasi dapat menggunakan fitur dan pengaturan Material yang disediakan oleh MaterialApp
4. StatelessWidget adalah widget yang tidak memiliki state yang dapat berubah selama widget tersebut digunakan, sedangkan StatefulWidget adalah widget yang memiliki state yang dapat berubah selama aplikasi berjalan. StatelessWidget digunakan untuk tampilan yang tidak memiliki state internal yang berubah, sedangkan StatefulWidget digunakan ketika terdapat state yang dapat berubah dan perubahan tersebut perlu ditampilkan pada UI.
5. BuildContext digunakan Flutter untuk mengetahui hubungan sebuah widget dengan widget lain di dalam widget tree. Dalam proyek ini, BuildContext context digunakan oleh Theme.of(context) untuk mencari informasi Theme yang tersedia untuk widget tersebut di dalam widget tree dalam method build.
6. Hot reload adalah fitur Flutter yang memungkinkan developer menerapkan perubahan kode ke aplikasi yang sedang berjalan tanpa harus menjalankan ulang aplikasi dari awal via flutter run -d chrome. hot reload cocok untuk perubahan kode yang tidak memerlukan inisialisasi ulang, hot restart digunakan ketika state atau proses awal aplikasi perlu diulang.

### AI Disclosure
saya menggunakan codex yang terintegrasi dengan vscode, pada aspek validator untuk link, fix conditional if pada collection yang ternyata tidak bisa diterapkan if biasa, dan juga implementasi yang cocok untuk showDatePicker.
- https://chatgpt.com/s/cx_6b03f0e754748191b1ebb684da01051d
- https://chatgpt.com/s/cx_6b03f0ffc308819188a74aba7d9e7b61
- https://chatgpt.com/s/cx_6b03f11197408191868a5569d20604c9

### Tugas 8
1. ibarat dalam stack, Navigator.pop() mem-pop elemen yang berisikan sebuah screen atau semacamnya dari ujung stack, Navigator.push() mem-push elemen, dan Navigator.pushReplacement melakukan pop pada ujung stack terlebih dahulu sebelum melakukan push elemen stack yang berisikan screen atau semacamnya. metode yang digunakan adalah Navigator.push(). opsi home di drawer menggunakan pushReplacement, sehingga ketika user menekan tombol back bawaan system, dia tidak kembali lagi ke screen sebelum home dan menetap disana, dan untuk kembali lagi, ia mereka harus menekan kartu aksi atau membuka left drawer dan membuat pilihan.
2. Scaffold menyediakan kerangka halaman yang seragam, seperti area konten, AppBar, dan Drawer. Dengan menempatkan AppBar dan Drawer pada setiap Scaffold, navigasi serta bagian atas halaman tetap konsisten, sementara isi tiap halaman dapat berbeda. penggunaan ColorScheme.primary yang saat ini menjadi color untuk beberapa tombol tanpa adanya redundancy (menurut saya hehe) 
3. tata letak formulir dibuat seperti itu agar user dapat lebih mudah mencari kolom input. Column menyusun kolom isian dan tombol simpan dari atas ke bawah, setiap isian dibungkus Padding dengan jarak 8 pixel di sekelilingnya, sehingga kolom tidak saling berdekatan dan lebih mudah dibaca, dan SingleChildScrollView membungkus kolom agar formulir tetap bisa discroll ketika tingginya melebihi ruang layar.
4. GlobalKey<FormState> menghubungkan form dengan kode tombol simpan, sehingga kode bisa memeriksa keadaan seluruh formulir. setiap validator memeriksa nilai kolomnya dan mengembalikan pesan kesalahan jika tidak valid dan null jika lolos. saat simpan ditekan, _formKey.currentState!.validate() menjalankan validator pada kolom-kolom di dalam form; jika ada yang gagal, hasilnya false sehingga dialog sukses tidak ditampilkan. contoh input tidak sukses pengisian link yang tidak ada scheme http atau https. memilih jenis input atau papan ketik tidak cukup karena inputan pengguna belum tentu lengkap, sehingga rule of thumbnya, kita tidak boleh percaya sepenuhnya dengan input pengguna.

### AI Disclosure
saya menggunakan Codex yang terintegrasi dengan vscode, dengan model gpt-6-luna untuk melakukan debugging dan memperbaiki masalah yang ada ketika menjalankan aplikasi
- https://chatgpt.com/s/cx_6b0da555e5b08191848c4404b938760c

### Tugas 9
1. @JsonSerializable(fieldRename: FieldRename.snake) membuat konversi model ke JSON menjadi konsisten dan otomatis mengubah nama field Dart dari menggunakan camelCase menjadi snake_case. @JsonKey(includeToJson: false) mengecualikan field tertentu dari JSON saat dikirim, seperti ID yang dibuat server atau data lokal tidak ikut terkirim.
2. Jika dibuat langsung di build(), setiap kali widget dibangun ulang, maka permintaan baru Future akan berpotensi untuk terkirim. Akibatnya aplikasi melakukan panggilan API yang berulang. Api Client melempat ApiException agar kegagalan dari sisi API tidak tersamarkan dengan null dan memiliki error message yang jelas.
3. Hal ini karena aplikasi mobile berkomunikasi dengan API melalui request yang terpisah dari browser, setelah login biasanya aplikasi menyimpan token yang dipakai untuk autentikasi, biasanya diletak di header Authorization: Token <token>. SessionAuthentication tetap diaktifkan agar alur browser tetap berfungsi (karena alur browser saat ini menggunakan cookie session).
4. Berkas *.g.dart adalah output yang digenerate dari build_runner sehingga sebaiknya file part tersebut dibuild dari masing-masing device untuk mencegah hasil generator untuk berbeda dari sumber model dan konfigurasi generator. job build menjalankan pemeriksaan standar proyek Flutter, termasuk format kode, analisis statis (flutter analyze), pengujian (flutter test) dan pengukuran cakupan tes, sedangkan build_apk dijalankan jika build berhasil, dimana job ini mengambil kode, menyiapkan Flutter stable, mengambil dependensi, membuat ulang berkas generator, dan membangun APK release dengan API_BASE_URL dari konfigurasi repository.