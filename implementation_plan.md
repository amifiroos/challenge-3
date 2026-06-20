# Rencana Implementasi - Book Tracking & Reading iOS App (Swift)

Dokumen ini menjelaskan langkah-langkah untuk membangun prototipe aplikasi **Native iOS** menggunakan **Swift & SwiftUI** berdasarkan desain *Hi-Fi* yang telah dianalisis.

---

## User Review Required

> [!IMPORTANT]
> **Penyimpanan Lokal:** Menggunakan **`UserDefaults`** dan properti wrapper **`@AppStorage`** dari SwiftUI untuk mempermudah sinkronisasi data progres dan kustomisasi pembaca di seluruh tampilan secara reaktif.

---

## Proposed Changes

Struktur file Swift akan disusun agar mudah diintegrasikan langsung ke dalam Xcode Project. Kita akan meletakkan seluruh kode sumber di dalam folder kerja `/Users/ami/Developer/challenge-3/BookTrackerApp`.

### 1. Struktur Folder Proyek iOS

```text
BookTrackerApp/
├── App/
│   └── BookTrackerApp.swift (Entry Point)
├── Models/
│   └── BookModels.swift (Data Structures)
├── ViewModels/
│   └── BookTrackerViewModel.swift (State Management)
├── Views/
│   ├── Home/
│   │   ├── HomeView.swift
│   │   └── GoalsAdjustView.swift (Bottom Sheet)
│   ├── Library/
│   │   └── LibraryView.swift
│   ├── Search/
│   │   └── SearchView.swift
│   ├── BookDetail/
│   │   ├── BookDetailView.swift
│   │   └── ShareSheetView.swift
│   ├── Reader/
│   │   ├── ReaderView.swift
│   │   └── ReaderSettingsView.swift
│   └── MainTabView.swift (Native TabView Navigation)
└── Preview Content/ (Assets & Mock Data)
```

### 2. Penjelasan Detail Implementasi Komponen SwiftUI

#### [NEW] [BookModels.swift](file:///Users/ami/Developer/challenge-3/BookTrackerApp/Models/BookModels.swift)
* Mengimplementasikan struktur data `UserSettings`, `ReadingProgress`, `ReadingSession`, `Book`, dan `Category` seperti yang tertuang dalam [data_structure_design.md](file:///Users/ami/.gemini/antigravity-ide/brain/d3c66f16-309a-43e5-bb68-049e360d93b5/data_structure_design.md).

#### [NEW] [BookTrackerViewModel.swift](file:///Users/ami/Developer/challenge-3/BookTrackerApp/ViewModels/BookTrackerViewModel.swift)
* Mengelola state data dengan kelas `@Observable` (atau `ObservableObject` tergantung versi iOS target).
* Memuat dan menyimpan data ke `UserDefaults` menggunakan `JSONEncoder` / `JSONDecoder`.
* Menyediakan data tiruan (*mock data*) buku dan kategori untuk kebutuhan peninjauan visual.

#### [NEW] [HomeView.swift](file:///Users/ami/Developer/challenge-3/BookTrackerApp/Views/Home/HomeView.swift)
* Implementasi halaman utama sesuai Hi-Fi design:
  * Bagian target membaca dengan kartu progres visual.
  * Kartu **"Continue Reading"** dengan aturan penayangan:
    * Menampilkan 1 buku yang paling terakhir dibuka/dibaca oleh pengguna (berdasarkan `updatedAt` terbaru).
    * Tetap ditampilkan meskipun progres membaca sudah mencapai 100% (Selesai/Tamat) dengan penyesuaian label menjadi *"100% completed"* atau *"Finished"*.
    * Kartu ini hanya disembunyikan jika Library pengguna benar-benar kosong (belum pernah berinteraksi dengan buku apa pun).
  * Daftar geser samping untuk rekomendasi dan kategori.
  * Menampilkan modal pengaturan target menggunakan `.sheet` bawaan SwiftUI.

#### [NEW] [LibraryView.swift](file:///Users/ami/Developer/challenge-3/BookTrackerApp/Views/Library/LibraryView.swift)
* Segmented control menggunakan `Picker` bergaya `.segmented`.
* Tab "Current Read" menampilkan daftar baris buku dengan bilah kemajuan (*ProgressView*).
* Tab "To Be Read" menampilkan grid buku menggunakan `LazyVGrid`.

#### [NEW] [ReaderView.swift](file:///Users/ami/Developer/challenge-3/BookTrackerApp/Views/Reader/ReaderView.swift)
* Layar baca dengan pemetaan dua mode tampilan (*Reader Themes & Settings*):
  * **Light Mode:** Grid pilihan warna latar cerah: *Original* (Putih), *Sepia* (Krem hangat), *Paper* (Abu-abu terang bertekstur), dan *Slate* (Abu-abu sedang).
  * **Dark Mode (Toggled via Moon Icon):** Grid pilihan warna latar gelap khusus anti-silau: *Original* (Hitam pekat), *Quiet* (Sangat gelap), *Paper* (Abu arang), *Bold* (Hitam teks tebal), *Calm* (Cokelat gelap hangat), dan *Focus* (Hijau-zaitun gelap).
* Integrasi panel kustomisasi menggunakan `.sheet` setengah layar (Medium Detent) dengan slider kecerahan (*brightness*) dan ukuran teks (*font size*).

#### [NEW] [MainTabView.swift](file:///Users/ami/Developer/challenge-3/BookTrackerApp/Views/MainTabView.swift)
* Menggunakan `TabView` bawaan SwiftUI untuk navigasi halaman utama (Home, Library, Search) guna mematuhi panduan aksesibilitas Apple HIG.
* Menerapkan warna sorotan aktif (.tint) menggunakan warna cokelat hangat sesuai palet warna desain Hi-Fi.

---

## Verification Plan

### Manual Verification
* **Menggunakan Xcode Preview:** Memanfaatkan fitur *Canvas/Preview* SwiftUI di Xcode untuk memvalidasi presisi desain masing-masing view (Light & Dark mode).
* **Menggunakan iOS Simulator:**
  * Menjalankan aplikasi di Simulator iPhone untuk menguji interaksi geser (*gesture*), transisi transparan navigasi, dan fungsionalitas bottom sheet.
  * Memastikan data perubahan target (Daily/Yearly Goal) tersimpan di memori perangkat simulasi secara persisten saat aplikasi ditutup dan dibuka kembali.
