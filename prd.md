Product Requirement Document (PRD) Pesan Code

---

Daftar Isi

1. Ringkasan Produk
2. Masalah & Solusi
3. Target Pengguna & Persona
4. Fitur & Alur Utama
   · 4.1 Onboarding
   · 4.2 Daftar Project
   · 4.3 Pilih Provider AI
   · 4.4 Setup API Key
   · 4.5 Chat Coding
   · 4.6 Editor Ringan
   · 4.7 Quick Actions
   · 4.8 Lampiran File
   · 4.9 Skill.md & Design.md (Pro)
   · 4.10 Ekspor & Backup (Pro)
   · 4.11 Manajemen Akun & Pro
5. Perbandingan Fitur Gratis vs Pro
6. Persyaratan Teknis
7. Desain UI/UX
8. Aturan Bisnis
9. Metrik Keberhasilan (KPI)
10. Risiko & Mitigasi
11. Catatan Rilis & Iterasi

---

1. Ringkasan Produk

Nama: Pesan Code
Tagline: “Coding dari HP semudah chat. Gratis selamanya.”
Deskripsi Singkat: Aplikasi mobile (Android/iOS) yang mengubah pengalaman ngoding dengan AI menjadi sesederhana berkirim pesan. Pengguna tinggal memilih provider AI gratis (Groq, DeepSeek, Gemini, OpenRouter), memasukkan API key masing-masing, lalu memulai percakapan coding. UI meniru Google Messages sehingga minim kurva belajar. Versi gratis memberikan akses penuh dengan batasan ringan (3 project, 1 file/chat), sementara langganan Pro (Rp15.000/bulan) menghapus seluruh batasan dan memberi fitur produktivitas premium seperti referensi Skill.md & Design.md, editor kode interaktif, Quick Actions lebih banyak, ekspor ke GitHub, dan backup cloud.
Platform: Android (prioritas), iOS (fase berikutnya)
Model Bisnis: BYOK (Bring Your Own Key) + Freemium (Pro subscription)

---

2. Masalah & Solusi

Masalah Solusi Pesan Code
Vibe coder pemula tidak memiliki laptop, hanya HP. Antarmuka chat yang ringan, editor built-in, dan preview langsung membuat HP menjadi workstation yang memadai.
Tidak tahu cara mengganti provider AI di terminal atau alat CLI. Daftar provider siap pakai dengan base URL terkonfigurasi. Tinggal pilih, isi key, langsung pakai.
Sulit mencari alternatif AI murah selain Sumopod (biaya per 1 juta token). Menyediakan pilihan provider gratis atau sangat murah (Groq gratis, DeepSeek murah) dengan panduan langsung ke halaman pendaftaran API key.
Perlu menyusun prompt berulang-ulang agar kode sesuai standar. Fitur Pro: Skill.md & Design.md otomatis menyisipkan instruksi ke setiap permintaan AI, menghasilkan kode yang konsisten dan profesional.

---

3. Target Pengguna & Persona

Persona 1: Pelajar/Vibe Coder Pemula

· Nama: Budi, 19 tahun
· Pekerjaan: Mahasiswa IT semester 2
· Perangkat: Smartphone Android 4GB RAM
· Kebutuhan: Ingin belajar coding sambil membuat proyek kecil (website, bot) tanpa harus membeli laptop. Budget terbatas, tidak mau keluar uang untuk AI.
· Pain Points: Tidak paham cara setting API, bingung mencari provider gratis.
· Keinginan: Solusi “chat lalu jadi” dengan panduan minim.

Persona 2: Freelancer Pemula

· Nama: Sari, 23 tahun
· Pekerjaan: Freelance web developer
· Perangkat: HP utama, kadang pinjam laptop
· Kebutuhan: Bisa mengerjakan revisi client dari HP, butuh hasil kode yang langsung rapi dan profesional.
· Pain Points: Klien minta revisi kecil tapi tidak di depan laptop. Ingin output yang konsisten dengan style guide.
· Keinginan: Fitur Pro (Skill.md, Design.md) untuk menjaga standar kode.

---

4. Fitur & Alur Utama

4.1 Onboarding

Tujuan: Memperkenalkan aplikasi, meminta izin notifikasi, dan menawarkan trial Pro.

Alur:

1. Splash screen 2 detik dengan logo Pesan Code.
2. Layar 1: Ilustrasi chat HP, teks “Coding tinggal chat, seperti kirim pesan.” Tombol Lanjut.
3. Layar 2: Pilih AI favorit (opsional). Menampilkan 4 opsi (Groq, DeepSeek, Gemini, OpenRouter) dengan deskripsi singkat. Pilihan ini bisa diubah nanti, jadi tidak mengunci. Tombol Lanjut.
4. Layar 3: Informasi batasan gratis dan tawaran Coba Pro Gratis 7 Hari. Tombol Mulai Coding langsung ke daftar project (gratis) atau tombol Coba Pro untuk memulai trial.
   · Jika user memilih Coba Pro, tampilkan Google Play Billing subscription (Rp15.000/bulan, trial 7 hari gratis). Jika berhasil, lanjut dengan status Pro.

Catatan: User bisa skip onboarding dengan tap “Lewati”.

4.2 Daftar Project (Home)

Deskripsi: Tampilan utama seperti daftar chat di Google Messages.

Komponen:

· Header: "Pesan Code", di sebelah kanan indikator status Pro ([PRO]) atau ikon mahkota jika gratis.
· Pencarian: Kolom search untuk mencari project.
· Daftar Project: Masing-masing item menampilkan:
  · Nama project (otomatis diambil dari pesan pertama atau diberi nama “Project Baru”)
  · Provider AI yang digunakan (ikon & label, misal 🦙 Groq)
  · Waktu terakhir aktif (relatif: “3 jam lalu”)
  · Cuplikan pesan terakhir (dari user atau AI)
· FAB (Floating Action Button): “Mulai Coding” berikon pesan baru (seperti FAB di Google Messages).
· Indikator Batasan Gratis: Di bagian bawah (jika gratis) muncul info “3/3 project terpakai” dengan tombol Upgrade ke Pro.

Aturan:

· Untuk pengguna gratis, maksimal 3 project tersimpan.
· Jika sudah 3 dan user mencoba membuat project baru, tampilkan dialog:
  ```
  Limit Project
  Versi gratis hanya bisa menyimpan 3 project.
  Hapus project lama atau upgrade ke Pro.
  [Upgrade Pro] [Hapus Project Lama]
  ```
· Swipe kiri pada item project → opsi Arsipkan atau Hapus. Hapus project menghapus seluruh riwayat chat dan file terkait.
· Swipe kanan → Ekspor (untuk Pro, langsung ke ZIP/GitHub; untuk gratis, hanya bisa salin teks).

4.3 Pilih Provider AI

Muncul setelah user mengetuk “Mulai Coding” atau saat akan membuat project baru.

Tampilan: Bottom sheet atau layar penuh dengan daftar 4 provider:

· Groq (🦙) – Llama 3.3 70B, gratis 30 req/mnt, paling cepat.
· DeepSeek (🧠) – DeepSeek V2.5, gratis/rate limit lunak, kualitas kode terbaik.
· Gemini (🌟) – Gemini 1.5 Flash, gratis 15 RPM, konteks panjang.
· OpenRouter (🔗) – Akses multi-model, ada model gratis terbatas.

Setiap item menampilkan deskripsi, kelebihan, dan tombol Pakai. User cukup tap, lalu lanjut ke setup API key jika belum ada.

Penyimpanan: Provider yang dipilih akan disimpan sebagai bagian dari project. User bisa mengganti provider di tengah percakapan (ikon 💬 di sebelah input chat).

4.4 Setup API Key

Kondisi 1: User belum pernah menyimpan API key untuk provider tersebut.

· Tampilan: kolom input API key, tombol Simpan & Hubungkan, dan di bawahnya tombol Dapatkan Gratis.
· Tombol Dapatkan Gratis membuka browser internal ke URL pendaftaran provider:
  · Groq: https://console.groq.com/keys
  · DeepSeek: https://platform.deepseek.com/api_keys
  · Gemini: https://aistudio.google.com/apikey
  · OpenRouter: https://openrouter.ai/keys
· Setelah user kembali ke aplikasi, kolom input bisa di-paste.
· Saat menekan Simpan & Hubungkan, aplikasi melakukan validasi dengan mengirim request uji (misal GET model atau list models) untuk memastikan key valid. Jika sukses, simpan key terenkripsi di penyimpanan lokal, lalu masuk ke layar chat. Jika gagal, tampilkan pesan error: “API key tidak valid, periksa kembali.”

Kondisi 2: API key sudah tersimpan.

· Langsung masuk ke chat tanpa diminta lagi. User bisa mengelola API key di Menu Utama → Kelola API Key.

Keamanan: API key disimpan di Android Keystore / iOS Keychain, dienkripsi dengan AES-256.

4.5 Chat Coding (Antarmuka Utama)

Tampilan: Mirip chat pada umumnya:

· Header: Nama project (bisa diedit dengan tap lama), provider AI yang aktif, dan jam sisa (meskipun tidak ada batasan waktu, tapi kita bisa menampilkan jumlah request yang sudah terpakai atau status koneksi). Untuk Pro, label [PRO] kecil.
· Area Chat: Balon pesan user (kanan) dan AI (kiri). Pesan AI menampilkan blok kode dengan syntax highlighting dan tombol aksi di bawahnya:
  · Salin – menyalin seluruh blok kode.
  · Preview – jika kode HTML/CSS/JS, buka di WebView internal.
  · Edit (Pro) – buka editor ringan.
  · Indikator jika balasan AI mengikuti Skill.md/Design.md (ikon centang hijau dengan teks “Mengikuti referensi”).
· Input Area:
  · Quick Actions Bar (di atas keyboard) – dapat di-scroll horizontal.
  · Lampiran file (ikon 📎) – membuka file picker. Untuk gratis, jika sudah ada 1 file, tombol diganti dengan informasi file yang sudah terpilih.
  · Kolom input teks – support multi-line.
  · Tombol Kirim (➤) – mengirim pesan.

Fungsionalitas Kirim:

1. User mengetik pesan dan/atau melampirkan file.
2. Aplikasi menggabungkan instruksi Skill.md/Design.md (jika Pro dan aktif) ke dalam system prompt atau menambahkannya di depan pesan user.
3. Mengirim request ke endpoint API provider (menggunakan base URL yang sudah dikonfigurasi) dengan model yang sesuai.
4. Menampilkan indikator loading (tiga titik berdetak).
5. Menerima streaming response (jika didukung) dan menampilkan teks secara bertahap, lalu memperbarui balon chat.
6. Jika terjadi error (misal rate limit, key invalid), tampilkan pesan error di dalam chat bubble dengan tombol Coba Lagi.

Penyimpanan Chat: Semua percakapan disimpan lokal (SQLite/Hive) agar bisa diakses offline. Untuk Pro, bisa backup ke Google Drive (enkripsi end-to-end opsional).

Fitur Tambahan Chat:

· Long press pesan AI → opsi “Tanya ulang”, “Minta versi lebih pendek”, “Debug error”.
· Tap blok kode → membuka Editor Ringan (lihat 4.6).

4.6 Editor Ringan

Tujuan: Memungkinkan user melihat dan (untuk Pro) mengedit kode hasil AI sebelum disalin/dipreview.

Alur:

1. User mengetuk blok kode di chat AI.
2. Bottom sheet muncul dengan kode ditampilkan dalam editor mirip Notepad:
   · Line numbers di sisi kiri.
   · Syntax highlighting sesuai bahasa (deteksi otomatis dari markdown atau ekstensi).
   · Untuk pengguna gratis: mode read-only, tidak bisa mengedit, tetapi bisa menyalin atau preview.
   · Untuk pengguna Pro: mode edit penuh, keyboard muncul, bisa mengubah konten.
3. Toolbar Editor:
   · 💾 Simpan (Pro) – menyimpan perubahan kembali ke dalam chat bubble (pesan AI yang asli akan diperbarui dengan kode hasil editan, dengan catatan kecil “(diedit)”).
   · 👁 Preview – jika format HTML/CSS/JS, buka di WebView.
   · 📋 Salin – salin seluruh isi editor.
   · 🔙 Kembali – tutup editor.
4. Jika terjadi perubahan, saat user menekan kembali, muncul konfirmasi “Simpan perubahan?” (Pro).

Detail Teknis: Editor menggunakan komponen dengan dukungan syntax highlighting (flutter_highlight atau similar). Ukuran font bisa diatur di pengaturan.

4.7 Quick Actions

Deskripsi: Baris tombol pintasan horizontal di atas keyboard untuk mempercepat instruksi tanpa mengetik.

Lokasi: Antara area chat dan area input teks, tetap terlihat saat keyboard muncul.

Daftar Tombol Default (Gratis):

1. 🔍 Jelaskan kode ini – mengirim prompt “Jelaskan kode di atas secara detail.”
2. 🐛 Cari error-nya – mengirim prompt “Temukan dan perbaiki error di kode ini.”

Tambahan untuk Pro (total 6):

1. 📱 Buat lebih responsif – “Buat kode HTML/CSS ini lebih responsif untuk mobile.”
2. ⚡ Optimalkan performa – “Optimalkan kode ini agar lebih efisien.”
3. 🧹 Rapikan kode – “Rapikan format kode dan tambahkan komentar jika perlu.”
4. ➕ Custom – user dapat membuat tombol sendiri (label + prompt). Maksimal 3 custom actions.

Perilaku: Saat tombol ditekan, teks prompt dikirim sebagai pesan user (bisa ditambah attachment jika ada). Tombol tidak langsung mengirim, melainkan mengisi input field dengan teks tersebut, sehingga user dapat menambah atau mengedit sebelum mengirim. (Agar tidak salah kirim). Atau konfigurasi opsi “Kirim langsung” di setelan.

Konteks-aware (opsional): Sistem mendeteksi bahasa kode terakhir untuk menyesuaikan prompt (misal “Jelaskan kode Python ini” jika kode Python).

4.8 Lampiran File

Alur:

1. User mengetuk ikon 📎.
2. Muncul file picker (dibatasi jenis file: teks, kode, gambar untuk beberapa provider multimodal nantinya).
3. Untuk pengguna gratis: jika sudah ada 1 file terlampir, file picker tidak bisa dibuka dan muncul snackbar “Versi gratis hanya bisa 1 file. Upgrade ke Pro untuk lampiran tak terbatas.”
4. Setelah memilih file, tampilkan preview card di atas kolom input (mirip lampiran di chat WhatsApp):
   · Nama file, ukuran, ikon tipe.
   · Tombol ✕ untuk menghapus.
   · Jika isi file adalah teks, tampilkan potongan beberapa baris pertama.
5. User dapat menambahkan file lagi jika Pro (maksimum 5 file sekaligus untuk mencegah overload prompt).
6. Saat pesan dikirim, isi file dibaca dan disertakan dalam prompt (sebagai lampiran, biasanya di-encode sebagai blok kode dengan path file).

Batasan: File > 500KB akan diberi peringatan dan mungkin ditolak oleh provider. Batasan ini bisa dikonfigurasi.

4.9 Skill.md & Design.md (Fitur Pro Inti)

Tujuan: Memberikan standar coding dan desain yang otomatis disisipkan ke setiap percakapan agar output AI konsisten dan profesional.

Manajemen Referensi:

· Terdapat Library Referensi bawaan (template) yang dapat langsung digunakan.
· User dapat membuat, mengedit, dan mengelola beberapa file referensi.

Jenis Referensi:

1. Skill.md – berisi aturan coding: bahasa, framework, style guide, best practice, struktur folder, testing, dll.
2. Design.md – berisi panduan desain: palet warna, tipografi, spacing, komponen UI, breakpoint responsif, dll.

Aktivasi per Project:
Di dalam project, di bawah input chat terdapat informasi “📚 Referensi Aktif: Skill.md, Design.md”. Tap membuka panel untuk mengaktifkan/menonaktifkan referensi untuk project tersebut. User bisa mengaktifkan beberapa referensi sekaligus (misal Skill.md + Design.md). Semua aktif akan digabung.

Pengaruh pada Prompt:
Sistem akan membuat system prompt tambahan dari isi referensi yang aktif. Contoh:

```
[SYSTEM]
Kamu adalah asisten coding. Ikuti aturan berikut:
- Gunakan TypeScript strict mode
- Setiap komponen harus memiliki loading & error state
...
[USER]
Buat halaman login
```

UI Manajemen:

· Menu utama → Kelola Referensi
· Daftar referensi yang dimiliki user (nama, tipe, pratinjau kecil).
· Tombol Tambah Referensi Baru → pilih jenis (Skill/Design) → buka editor.
· Editor dengan syntax markdown, line numbers, dan kemampuan menyimpan.
· Tersedia Template Bawaan yang bisa dipilih (Next.js+Tailwind, React Native, Python FastAPI) untuk mempercepat setup.

Library Komunitas (Pro):

· Pengguna Pro dapat mempublikasikan referensinya ke library publik (dengan moderasi ringan).
· Pengguna lain dapat menambahkan referensi dari library ke koleksi mereka.
· Fitur rating dan pencarian.

4.10 Ekspor & Backup (Pro)

· Ekspor ke GitHub:
  · User menghubungkan akun GitHub (OAuth).
  · Di layar project, tombol “Ekspor ke GitHub” memungkinkan user membuat repository baru atau commit ke repo yang sudah ada.
  · Aplikasi akan mengonversi file-file yang dihasilkan di chat (diekstrak dari blok kode) menjadi file fisik dan push ke repo.
· Ekspor ZIP:
  · Mengunduh semua file dari project (kode yang diekstrak dari chat) sebagai arsip ZIP ke penyimpanan lokal.
· Backup Google Drive (Pro):
  · Opsi backup otomatis mingguan semua project dan referensi ke Google Drive (format terenkripsi).
  · Restore dari backup jika ganti HP.

4.11 Manajemen Akun & Pro

· Tidak ada registrasi akun wajib. Aplikasi bekerja offline-first dengan penyimpanan lokal.
· Langganan Pro dikelola melalui Google Play Billing (untuk Android) atau App Store (iOS).
· Status Pro dicek secara lokal dan daring (validasi receipt).
· Trial 7 hari: User dapat memulai trial gratis tanpa biaya di muka. 24 jam sebelum trial berakhir, tampilkan notifikasi. Jika tidak dilanjutkan, otomatis kembali ke versi gratis tanpa kehilangan data, namun akses fitur Pro terkunci. Project yang lebih dari 3 tetap ada tapi tidak bisa dibuat baru dan tidak bisa dibuka sampai dihapus hingga <=3 atau upgrade ulang.

---

5. Perbandingan Fitur Gratis vs Pro

Fitur Gratis Pro (Rp15.000/bulan)
Chat AI dengan provider pilihan ✅ ✅
Multiple provider (Groq, DeepSeek, Gemini, OpenRouter) ✅ ✅
Simpan project Maks. 3 Unlimited
Lampiran file per chat 1 file Unlimited (maks 5)
Editor Kode (line numbers, syntax highlight) View-only Edit + simpan perubahan
Quick Actions 2 (Jelaskan, Cari error) 6 (termasuk custom)
Skill.md & Design.md ❌ ✅ (buat, edit, aktifkan)
Library referensi komunitas ❌ ✅
Ekspor ke GitHub ❌ ✅
Ekspor ZIP project ❌ ✅
Backup ke Google Drive ❌ ✅
Tema editor Default 10+ pilihan
Iklan Banner kecil Tidak ada
Support Komunitas Prioritas (chat/email)

---

6. Persyaratan Teknis

6.1 Platform & Bahasa Pemrograman:

· Flutter (Dart) untuk cross-platform Android & iOS agar efisien.
· Android API level 24+ (Android 7.0), iOS 15+.

6.2 Arsitektur:

· State management: Riverpod atau Bloc.
· Local database: Hive (NoSQL, cepat) untuk project, chat, referensi, API keys terenkripsi.
· Enkripsi: flutter_secure_storage untuk menyimpan API keys dan token OAuth.
· Networking: dio untuk HTTP requests, dengan interceptor untuk error handling.
· Dependensi penting:
  · flutter_markdown untuk rendering markdown chat.
  · highlight / flutter_highlight untuk syntax highlighting di editor.
  · webview_flutter untuk preview HTML.
  · file_picker untuk lampiran.
  · google_sign_in dan googleapis untuk backup Drive.
  · github_oauth / webview untuk OAuth GitHub.
  · in_app_purchase untuk subscription.

6.3 Konfigurasi Provider:
Konfigurasi default disimpan dalam kode (hardcoded) untuk setiap provider, meliputi:

· base_url
· default_model
· api_key_placeholder
· registration_url
· supported_features (streaming, multimodal, dll)

Contoh struktur:

```dart
{
  'id': 'groq',
  'name': 'Groq',
  'base_url': 'https://api.groq.com/openai/v1',
  'default_model': 'llama-3.3-70b-versatile',
  'registration_url': 'https://console.groq.com/keys',
  'requires_api_key': true,
  'free_tier_info': '30 req/mnt gratis',
}
```

6.4 Validasi API Key:
Lakukan request ringan (misal GET /models) dengan header Authorization: Bearer <key>. Jika response 200, key valid. Simpan indikator is_valid di database.

6.5 Streaming Chat:
Provider yang mendukung streaming (Groq, DeepSeek, OpenAI-compatible) akan menggunakan Server-Sent Events (SSE). Flutter parsing dengan dio dan stream controller. Tampilkan teks secara bertahap.

6.6 Keamanan Data:

· Semua data chat lokal tidak dienkripsi penuh untuk performa, tapi API key dienkripsi.
· Backup ke Drive dienkripsi dengan kunci yang diturunkan dari akun Google.
· Tidak ada data yang dikirim ke server pihak ketiga selain ke provider AI yang dipilih.

---

7. Desain UI/UX

7.1 Prinsip Desain:

· Mengadopsi Material You (Android 12+) dengan warna dinamis berdasarkan wallpaper perangkat.
· Tata letak mengikuti aplikasi Google Messages agar familiar:
  · Daftar item dengan avatar bulat, teks ringkas.
  · Chat dengan balon rounded, grouping waktu.
· Bottom navigation tidak diperlukan; navigasi utama berbasis tumpukan (stack) dari daftar project ke chat.

7.2 Tema:

· Light dan Dark mode, mengikuti setelan sistem.
· Warna aksen: Biru (#4285F4) untuk tombol utama, gradien ungu-biru untuk Pro.

7.3 Tipografi:

· Font utama: Google Sans Text / system default sans-serif.
· Ukuran: body 14sp, judul 16sp, kode 13sp monospace (JetBrains Mono atau Roboto Mono).

7.4 Komponen Kunci:

· Project List Item: Avatar (inisial provider), nama project, cuplikan pesan terakhir, timestamp.
· Chat Bubble: Border radius 16dp, warna user: biru (#E3F2FD dark mode menyesuaikan), warna AI: putih/abu-abu.
· Editor Bottom Sheet: Menggunakan DraggableScrollableSheet dengan pegangan, tinggi 70% layar.
· Quick Actions Bar: SingleChildScrollView horizontal dengan chip berisi ikon+teks.
· Referensi Aktif Indicator: Chip kecil di bawah header chat bertuliskan “📚 Skill + Design”.

---

8. Aturan Bisnis

1. BYOK Ketat: Pengguna wajib memiliki API key sendiri dari provider. Tidak ada proxy atau penjualan token oleh Pesan Code. Aplikasi hanya memfasilitasi koneksi.
2. Batasan Gratis:
   · Maksimum 3 project.
   · 1 lampiran file/chat.
   · Quick Actions 2.
   · Iklan banner (AdMob) di layar daftar project dan sesekali di chat (tidak mengganggu).
3. Pro Subscription:
   · Harga: Rp15.000/bulan (atau setara regional pricing Google Play).
   · Free trial 7 hari untuk pengguna baru.
   · Pembelian via In-App Purchase (IAP) Google Play Billing.
   · Kelola langganan dari Google Play. Tidak ada pembelian di luar toko.
4. Tidak Ada Batasan Waktu atau Request Harian: Semua penggunaan AI bergantung pada limit yang ditetapkan provider (rate limit, token/day). Pesan Code tidak menambah batasan.
5. Privasi: Tidak ada pengumpulan data pribadi kecuali yang diperlukan untuk langganan (email akun Google). Riwayat chat hanya ada di perangkat user.

---

9. Metrik Keberhasilan (KPI)

Akuisisi & Retensi:

· Jumlah download (Play Store): target 10.000 di bulan pertama.
· DAU (Daily Active Users) dan MAU.
· Retensi Day-1, Day-7, Day-30.

Konversi:

· Persentase pengguna yang memulai trial Pro.
· Tingkat konversi dari trial ke berbayar (target >20%).
· Pendapatan bulanan dari subscription.

Engagement:

· Rata-rata jumlah chat per hari per user.
· Jumlah project yang dibuat.
· Penggunaan fitur Skill.md/Design.md (berapa persen user Pro yang membuat referensi).

Kepuasan:

· Rating Play Store (target >4.5).
· Ulasan positif terkait kemudahan dan kualitas output AI.

---

10. Risiko & Mitigasi

Risiko Dampak Mitigasi
Provider AI gratis berubah kebijakan (mis. Groq tidak gratis lagi) Fitur inti terganggu Selalu punya alternatif; deteksi error 402/403 dan arahkan user ke provider lain. Perbanyak opsi provider.
Keterbatasan memori HP saat chat panjang Aplikasi lemot Arsitektur lazy loading chat, batasi render riwayat 50 pesan terakhir, sisanya di-load on-demand.
Kebocoran API key jika perangkat di-root Keamanan data Enkripsi dengan flutter_secure_storage, edukasi user.
Komplain karena iklan di versi gratis Rating turun Pastikan iklan tidak mengganggu (banner kecil, tidak di chat). Freemium yang adil.
Persaingan dengan aplikasi serupa Turun minat Fokuskan keunggulan: UI chat simpel, BYOK tanpa mark-up, Skill.md/Design.md sebagai pembeda.
Pelanggan Pro merasa tidak puas dengan fitur Churn tinggi Dengarkan feedback, tambah value (library referensi, tema, integrasi lain).

---

11. Catatan Rilis & Iterasi

v1.0 – MVP (Android):

· Onboarding, daftar project, chat dengan Groq & DeepSeek.
· Setup API key, lampiran 1 file, Quick Actions dasar.
· Versi gratis dengan batasan.
· Pro subscription (trial 7 hari) termasuk Skill.md, Design.md, editor interaktif, ekspor ZIP.
· Iklan banner.

v1.1 – Perbaikan & Tambahan:

· Integrasi Gemini, OpenRouter.
· Quick Actions custom.
· Backup Google Drive.
· Ekspor GitHub.
· Library referensi komunitas.

v1.2 – iOS Release:

· Port ke iOS dengan penyesuaian UI (Cupertino untuk komponen tertentu opsional, tetap Material).
· In-App Purchase App Store.

Fase Selanjutnya:

· Fitur kolaborasi (multi-user dalam satu project).
· Integrasi dengan penyimpanan cloud lain (OneDrive, Dropbox).
· Mode suara (speech-to-text) untuk coding.
· Dukungan untuk model gambar (jika provider menyediakan) untuk chat multimodal.
