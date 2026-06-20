# Penjelasan Sederhana Cara Kerja Data Aplikasi (Untuk Non-IT)

Dokumen ini menjelaskan bagaimana aplikasi menyimpan informasi aktivitas membaca Anda di dalam HP, menggunakan analogi dunia nyata tanpa istilah pemrograman yang rumit.

---

## Bagaimana HP Mengingat Aktivitas Membaca Anda?

Bayangkan aplikasi ini memiliki sebuah lemari arsip kecil di dalam HP Anda. Di dalam lemari tersebut, terdapat **4 jenis berkas/catatan utama** yang disimpan agar aplikasi tahu buku apa yang Anda baca dan apa saja target Anda.

Berikut adalah penjelasan masing-masing catatan tersebut:

---

### 1. Setelan Membaca Anda (`UserSettings`)
> **Analogi:** Seperti menyetel posisi kaca spion dan kursi mobil agar nyaman sebelum berkendara.

Berkas ini khusus menyimpan preferensi pribadi Anda. Jika Anda mengubah setelan ini, aplikasi akan langsung menyesuaikan diri.
* **Target Membaca Harian:** Berapa menit Anda ingin membaca setiap hari (contoh: 45 menit).
* **Target Buku Tahunan:** Berapa banyak buku yang ingin Anda tamatkan tahun ini (contoh: 24 buku).
* **Kenyamanan Layar (Dua Mode Tampilan):** 
  * **Light Mode (Mode Terang):** Pilihan warna kertas cerah (Original/Putih, Sepia/Krem hangat, Paper/Abu-abu bertekstur, Slate/Abu-abu sedang).
  * **Dark Mode (Mode Gelap):** Ketika ikon bulan diaktifkan, kertas akan berganti ke pilihan gelap khusus agar mata tidak silau (Original/Hitam pekat, Quiet/Sangat gelap, Paper/Abu arang, Bold/Hitam tebal, Calm/Cokelat gelap hangat, Focus/Hijau zaitun gelap).
* **Cara Membalik Halaman:** Apakah Anda lebih suka menggeser layar ke samping (*Swipe*) atau menggulir layar ke bawah (*Scroll*).

---

### 2. Pembatas Buku Digital (`ReadingProgress`)
> **Analogi:** Seperti melipat ujung halaman kertas atau menyelipkan pembatas buku fisik agar Anda tidak lupa terakhir membaca sampai halaman berapa.

Setiap buku yang Anda sentuh di dalam aplikasi akan memiliki "kartu progres" tersendiri. Kartu ini bertugas mencatat:
* **Status Buku:** Apakah buku ini baru sekadar dimasukkan daftar keinginan (*To Be Read*), sedang aktif dibaca (*Current Read*), atau sudah tamat (*Completed*).
* **Posisi Membaca:** Anda sedang di halaman berapa sekarang (misalnya: halaman 50 dari total 100 halaman).
* **Persentase Progres:** Aplikasi secara otomatis menghitung kemajuan Anda (contoh: jika Anda di halaman 50 dari 100, berarti Anda sudah menyelesaikan 50% buku tersebut).

---

### 3. Buku Harian Waktu Membaca (`ReadingSession`)
> **Analogi:** Seperti mencatat durasi olahraga Anda di kalender setiap hari (misal: "Senin lari 20 menit, Selasa lari 30 menit").

Setiap kali Anda menutup buku setelah selesai membaca, aplikasi akan mencatat durasi waktu yang baru saja Anda habiskan.
* **Catatannya berisi:** *"Pada tanggal 19 Juni, Anda membaca buku 'The Poppy War' selama 15 menit."*
* **Mengapa ini dicatat?** Catatan menit ini akan dijumlahkan setiap hari oleh aplikasi. Jika totalnya sudah mencapai target harian Anda (misal targetnya 45 menit), maka aplikasi akan memunculkan tanda selamat bahwa target harian Anda hari ini sudah tercapai!

---

### 4. Katalog Perpustakaan (`Book` & `Category`)
> **Analogi:** Seperti buku-buku yang terpajang rapi di rak toko buku beserta papan penunjuk kategorinya (Novel, Sejarah, Sains).

Ini adalah data dasar perpustakaan yang sifatnya tetap dan tidak bisa Anda ubah-ubah. Data ini hanya bertugas menampilkan pajangan informasi di layar HP, seperti:
* **Identitas Buku:** Judul buku, nama penulis, sinopsis cerita, jumlah total halaman, dan gambar sampul buku.
* **Kategori Buku:** Pengelompokan buku (misal: Romance, Fantasy, Sci-Fiction).
