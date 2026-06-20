# Desain Struktur Data (iOS Swift / Local Persistence) - Preview App

Dokumen ini menjelaskan rancangan penyimpanan data untuk aplikasi **Native iOS (Swift & SwiftUI)**. Seluruh data disimpan langsung di HP pengguna menggunakan **`UserDefaults`** (memori penyimpanan sederhana bawaan iPhone).

---

## 1. Tempat Penyimpanan Utama (`UserDefaults`)

Aplikasi akan menyimpan 3 laci penyimpanan utama di dalam memori iPhone:
* **`app_user_settings`**: Laci untuk menyimpan setelan target harian dan tampilan.
* **`app_reading_progress`**: Laci untuk menyimpan daftar buku di perpustakaan (*Library*) beserta halaman terakhir yang dibaca.
* **`app_reading_sessions`**: Laci untuk mencatat riwayat waktu membaca (menit) setiap harinya.

---

## 2. Struktur Data (Swift Structs) & Penjelasan Sederhana

### A. Pengaturan Pengguna (`UserSettings`)

> [!NOTE]
> **Apa maksudnya ini?**
> Ini adalah data **profil setelan** Anda. Fungsinya untuk mengingat target harian Anda (misal: 45 menit), target tahunan (misal: 24 buku), serta pilihan tampilan layar saat membaca (seperti ukuran tulisan, warna latar sepia/gelap, dan mode geser/gulir).

```swift
import Foundation

struct UserSettings: Codable {
    var dailyGoalMinutes: Int = 45       // Target membaca harian (menit)
    var yearlyGoalBooks: Int = 24        // Target membaca tahunan (jumlah buku)
    var preferredTheme: AppTheme = .light // Tema aplikasi umum (Terang/Gelap)
    var reader: ReaderSettings = ReaderSettings()
    
    enum AppTheme: String, Codable {
        case light
        case dark
    }
    
    struct ReaderSettings: Codable {
        var isDarkMode: Bool = false         // Menentukan apakah mode membaca gelap (Dark Mode) aktif
        var lightTheme: LightTheme = .sepia  // Pilihan tema saat Light Mode aktif
        var darkTheme: DarkTheme = .calm     // Pilihan tema saat Dark Mode aktif
        var fontSizeScale: Double = 1.0     // Ukuran besar/kecil huruf
        var scrollMode: ScrollMode = .scroll // Cara pindah halaman (Geser samping atau Gulir ke bawah)
    }
    
    enum LightTheme: String, Codable, CaseIterable {
        case original // Putih bersih
        case sepia    // Krem hangat (nyaman di mata)
        case paper    // Abu-abu terang bertekstur
        case slate    // Abu-abu sedang
    }
    
    enum DarkTheme: String, Codable, CaseIterable {
        case original // Hitam pekat
        case quiet    // Sangat gelap (abu-abu gelap)
        case paper    // Abu-abu arang
        case bold     // Hitam pekat dengan tulisan tebal
        case calm     // Cokelat-gelap hangat (selected di screenshot)
        case focus    // Hijau-zaitun gelap
    }
    
    enum ScrollMode: String, Codable {
        case scroll
        case swipe
    }
}
```

---

### B. Progres Membaca Perpustakaan (`ReadingProgress`)

> [!NOTE]
> **Apa maksudnya ini?**
> Ini adalah **catatan kartu perpustakaan** untuk setiap buku Anda. Setiap kali Anda menambahkan buku ke rak *"To Be Read"* (Ingin Dibaca) atau mulai membaca *"Current Read"*, kartu ini akan mencatat: **sedang di halaman berapa**, **sudah berapa persen selesai**, dan **kapan** Anda mulai atau menyelesaikannya.

```swift
import Foundation

enum ReadingStatus: String, Codable {
    case currentRead = "CURRENT_READ" // Sedang dibaca aktif
    case toBeRead = "TO_BE_READ"     // Daftar keinginan (belum dibaca)
    case completed = "COMPLETED"     // Sudah selesai dibaca
}

struct ReadingProgress: Codable, Identifiable {
    var id: String { bookId }
    let bookId: String               // ID unik buku yang dihubungkan
    var status: ReadingStatus        // Status saat ini (Sedang dibaca / Ingin dibaca / Selesai)
    var currentPage: Int             // Halaman terakhir yang dibuka pengguna
    var totalPages: Int              // Total halaman buku tersebut
    var startedAt: Date?             // Tanggal mulai membaca
    var completedAt: Date?           // Tanggal selesai membaca (jika sudah tamat)
    var updatedAt: Date              // Waktu terakhir pengguna membuka buku ini
    
    // Rumus otomatis untuk menghitung persentase progres membaca (cth: Halaman 50 dari 100 = 50%)
    var progressPercentage: Int {
        guard totalPages > 0 else { return 0 }
        return Int((Double(currentPage) / Double(totalPages)) * 100)
    }
}
```

---

### C. Sesi Membaca (`ReadingSession`)

> [!NOTE]
> **Apa maksudnya ini?**
> Ini adalah **buku harian menit membaca** Anda. Setiap kali Anda selesai membaca (misal membaca selama 15 menit), aplikasi akan mencatat: *"Buku A dibaca selama 15 menit pada tanggal 19 Juni"*. Angka-angka inilah yang nantinya dijumlahkan untuk menentukan apakah Anda sudah mencapai target target harian (*Daily Goal*) Anda hari ini atau belum.

```swift
import Foundation

struct ReadingSession: Codable, Identifiable {
    let id: UUID                 // ID unik catatan sesi ini
    let bookId: String           // Buku apa yang dibaca
    let durationMinutes: Int     // Berapa menit Anda membaca dalam sesi ini
    let date: String             // Format Tanggal (YYYY-MM-DD), contoh: "2026-06-19"
    let createdAt: Date          // Waktu detail pencatatan
}
```

---

### D. Katalog Buku & Kategori (`Book` & `Category`)

> [!NOTE]
> **Apa maksudnya ini?**
> Ini adalah data **katalog permanen** toko buku/perpustakaan. Data ini sifatnya tetap (tidak berubah karena aktivitas membaca Anda) dan hanya berisi informasi pajangan seperti judul, penulis, sinopsis cerita, rating bintang, dan gambar sampul buku.

```swift
struct Category: Identifiable {
    let id: String
    let name: String
    let description: String
    let imageName: String // Nama gambar di galeri aplikasi
    let slug: String
}

struct Book: Identifiable {
    let id: String
    let categoryId: String
    let title: String
    let author: String
    let coverImageName: String // Gambar sampul
    let rating: Double         // Skor rating (cth: 4.9)
    let totalPages: Int        // Ketebalan buku (halaman)
    let synopsis: String       // Sinopsis cerita
    let content: String        // Isi cerita dummy untuk dicoba dibaca
}
```
