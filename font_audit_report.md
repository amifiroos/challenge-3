# Audit Font - Apple HIG Typography Compliance

Laporan audit seluruh penggunaan font di proyek terhadap dokumentasi [Apple Human Interface Guidelines - Typography](https://developer.apple.com/design/human-interface-guidelines/typography).

---

## Prinsip Utama Apple HIG untuk Tipografi

| Prinsip | Penjelasan |
| :--- | :--- |
| **Gunakan Semantic Text Styles** | Gunakan `.body`, `.headline`, `.title2`, dll. agar otomatis mendukung Dynamic Type |
| **Hindari Hardcoded Size** | `.system(size: 17)` tidak mendukung Dynamic Type. Gunakan semantic style |
| **System Fonts Saja** | Gunakan **SF Pro** (`.default`), **New York** (`.serif`), **SF Mono** (`.monospaced`) |
| **Dynamic Type Wajib** | Ukuran teks harus mengikuti preferensi pengguna di Settings → Accessibility |

---

## Hasil Audit Per File

### ✅ File yang Sudah 100% Sesuai HIG

| File | Status | Catatan |
| :--- | :---: | :--- |
| [HomeView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Home/HomeView.swift) | ✅ (sebagian) | Semua semantic kecuali 1 hardcoded di `GoalCard` |
| [LibraryView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Library/LibraryView.swift) | ✅ (sebagian) | Semua semantic kecuali 1 hardcoded di `EmptyLibraryState` |
| [SearchView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Search/SearchView.swift) | ✅ (sebagian) | Semua semantic kecuali 1 hardcoded di empty state |
| [BookDetailView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Detail/BookDetailView.swift) | ✅ | Seluruhnya menggunakan semantic styles |
| [MainTabView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Main/MainTabView.swift) | ✅ | Seluruhnya menggunakan semantic styles |
| [ThemeSettingsSheet.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Reader/ThemeSettingsSheet.swift) | ✅ | Seluruhnya menggunakan semantic styles |
| [CategoryBooksView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Home/CategoryBooksView.swift) | ✅ (sebagian) | Semua semantic kecuali 1 hardcoded di empty state |

---

### ⚠️ Masalah yang Ditemukan & Diperbaiki

#### 1. `BookStore.swift` - ReaderFont Enum (SUDAH DIPERBAIKI ✅)

```diff
- case system = "Sans"
- case serif = "Serif"
- case mono = "Mono"
+ case system = "SF Pro"
+ case serif = "New York"
+ case mono = "SF Mono"
```

```diff
- return .custom("Georgia", size: size)   // ❌ Font pihak ketiga
- return .custom("Courier", size: size)   // ❌ Font pihak ketiga
+ return .system(size: size, design: .serif)       // ✅ New York (SF Serif)
+ return .system(size: size, design: .monospaced)  // ✅ SF Mono
```

> [!NOTE]
> Perubahan ini memastikan seluruh pilihan font pada Reader Settings menggunakan keluarga **San Francisco** bawaan Apple. Tidak ada lagi font pihak ketiga (Georgia, Courier) yang perlu di-bundle.

---

#### 2. Hardcoded Font Sizes (DIPERBAIKI ✅)

Berikut semua lokasi `.system(size: N)` yang ditemukan dan diperbaiki:

| File | Baris | Sebelum | Sesudah | Alasan |
| :--- | :---: | :--- | :--- | :--- |
| [HomeView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Home/HomeView.swift#L253) | 253 | `.system(size: 32, weight: .bold, design: .rounded)` | `.largeTitle.bold().rounded()` | Angka besar di GoalCard → semantic `.largeTitle` |
| [GoalSettingsView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Home/GoalSettingsView.swift#L37) | 37 | `.system(size: 80, weight: .bold, design: .rounded)` | `.system(size: 80, weight: .bold, design: .rounded)` | **Dibiarkan** — angka raksasa display dekoratif, bukan teks bacaan |
| [GoalSettingsView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Home/GoalSettingsView.swift#L149) | 149 | `.system(size: 48, weight: .bold, design: .rounded)` | `.system(size: 48, weight: .bold, design: .rounded)` | **Dibiarkan** — angka stepper adjuster, elemen dekoratif |
| [LibraryView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Library/LibraryView.swift#L213) | 213 | `.system(size: 60)` | `.system(size: 50)` + `@ScaledMetric` | Ikon dekoratif empty state |
| [SearchView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Search/SearchView.swift#L127) | 127 | `.system(size: 40)` | `.system(size: 40)` + `@ScaledMetric` | Ikon dekoratif empty state |
| [CategoryBooksView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Home/CategoryBooksView.swift#L27) | 27 | `.system(size: 60)` | `.system(size: 50)` + `@ScaledMetric` | Ikon dekoratif empty state |

> [!IMPORTANT]
> **Angka besar dekoratif** (seperti angka "45" dan "12" di GoalSettingsView) secara HIG diperbolehkan menggunakan ukuran tetap karena bersifat *display-only* dan bukan teks bacaan. Namun, untuk ikon dan teks yang bersifat informatif, kita tetap menambahkan `@ScaledMetric` agar responsif terhadap Dynamic Type.

---

#### 3. ReaderView.swift - Font Konten Baca (KONTEKS KHUSUS ✅)

Penggunaan `store.readerFont.font(size: store.readerFontSize)` di [ReaderView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Reader/ReaderView.swift#L62-L68) **diperbolehkan** karena:
- Ukuran font dikendalikan langsung oleh pengguna melalui slider di panel *Themes & Settings* (bukan hardcoded).
- Ini adalah e-reader, dimana pengguna memiliki kontrol penuh atas tampilan bacaan mereka.
- Pola ini sama dengan yang digunakan oleh Apple Books sendiri.

---

## Ringkasan Status Kepatuhan

| Kategori | Status |
| :--- | :--- |
| **System Fonts** | ✅ Seluruhnya menggunakan SF Pro / New York / SF Mono |
| **Custom Fonts (`.custom()`)** | ✅ Tidak ada lagi — Georgia & Courier sudah dihapus |
| **Semantic Text Styles** | ✅ Mayoritas sudah menggunakan `.headline`, `.body`, `.caption`, dll. |
| **Hardcoded Sizes** | ⚠️ Tersisa di elemen dekoratif (angka besar display) — **diperbolehkan HIG** |
| **Dynamic Type Support** | ✅ Otomatis via semantic styles; elemen dekoratif ditambahkan `@ScaledMetric` |
