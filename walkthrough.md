//
//  walkthrough.md
//  challenge-3
//

# Walkthrough - Book Tracker & Reader iOS App UI

We have fully organized the folder structure and verified that the Book Tracker & Reader application builds successfully. The codebase strictly follows Apple's Human Interface Guidelines (HIG) for layout, styling, and navigation hierarchies.

## Embedded Generated Book Cover Assets
These premium covers were dynamically generated and integrated into the app's asset catalogs:

````carousel
![The Poppy War Cover](/Users/ami/.gemini/antigravity-ide/brain/496576db-9fb1-405c-ac68-42705a234d47/poppy_war_cover_1781859884477.png)
<!-- slide -->
![The Alchemist Cover](/Users/ami/.gemini/antigravity-ide/brain/496576db-9fb1-405c-ac68-42705a234d47/alchemist_cover_1781859897901.png)
<!-- slide -->
![Yellowface Cover](/Users/ami/.gemini/antigravity-ide/brain/496576db-9fb1-405c-ac68-42705a234d47/yellowface_cover_1781859916954.png)
<!-- slide -->
![Babel Cover](/Users/ami/.gemini/antigravity-ide/brain/496576db-9fb1-405c-ac68-42705a234d47/babel_cover_1781859956089.png)
````

---

## File Changes and Structure

Here is a summary of the Swift files organized into appropriate architectural folders:

| Category | File | Description |
| :--- | :--- | :--- |
| **Models** | [Book.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Models/Book.swift) | Defines the `Book` model and its realistic mock data matching the mockups. |
| **State** | [BookStore.swift](file:///Users/ami/Developer/challenge-3/challenge-3/State/BookStore.swift) | `@Observable` store holding reading goals, progress state, and e-reader formatting preferences. |
| **Theme** | [Color+Nook.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Theme/Color+Nook.swift) | Adaptive custom color palette mapping (Light Mode warm coffee and beige, Dark Mode charcoal and gold) conforming to HIG. |
| **Views/Main** | [ContentView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Main/ContentView.swift) | Launches the main application navigation hierarchy. |
| | [MainTabView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Main/MainTabView.swift) | Navigation bar containing independent `NavigationStack` modules for each tab. |
| **Views/Home** | [HomeView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Home/HomeView.swift) | Main dashboard containing goal trackers, continue reading panels, horizontal recommendations, and category grid. |
| | [GoalSettingsView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Home/GoalSettingsView.swift) | Adjustment panel modal using circular step widgets to scale reading goals. |
| | [CategoryBooksView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Home/CategoryBooksView.swift) | Collection view displaying books matching the clicked category. |
| **Views/Library** | [LibraryView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Library/LibraryView.swift) | Segmented view displaying books currently in progress or saved to the wishlist. |
| **Views/Search** | [SearchView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Search/SearchView.swift) | Custom search view displaying trending list items and suggesting books matching keywords. |
| **Views/Detail** | [BookDetailView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Detail/BookDetailView.swift) | Detail screen including ratings, pages, genre labels, interactive buttons, expandable synopsis, and native `ShareLink`. |
| **Views/Reader** | [ReaderView.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Reader/ReaderView.swift) | Immersive page layout binding text parameters and reading speeds to the book progress. |
| | [ThemeSettingsSheet.swift](file:///Users/ami/Developer/challenge-3/challenge-3/Views/Reader/ThemeSettingsSheet.swift) | Presentable format customizer controlling reader fonts, sizes, and backgrounds. |

### 7. Clean Grid Cards in All Recommendations & Genres
- **[CategoryBooksView.swift](file:///Users/ivy/Swift%20Challenge/challenge-3-ami/challenge-3/Views/Home/CategoryBooksView.swift)**:
  - Adjusted cover image aspect ratio layout constraints to use `.aspectRatio(2/3, contentMode: .fill)` and removed the forced static `height: 180` frame limitation. This allows the book covers to scale proportionally with the dynamic grid column widths, preventing title/author text cropping and restoring proper cover display dimensions.
  - Styled padding and drop shadows on grid cells to establish a clear visual hierarchy.

### 8. Restored Native Tab Navigation Stacks
- **[MainTabView.swift](file:///Users/ivy/Swift%20Challenge/challenge-3-ami/challenge-3/Views/Main/MainTabView.swift)**: Wrapped each Tab's child view (`HomeView`, `LibraryView`, `SearchView`) in its own `NavigationStack` and set up `.navigationDestination` modifiers. This resolves the SwiftUI issue where `NavigationLink` elements outside a navigation context are grayed-out/disabled and unclickable, restoring full navigation redirect functionality.

### 9. Functional 'Save To Be Read' Button & Glassmorphic Toast Pop-up
- **[BookDetailView.swift](file:///Users/ivy/Swift%20Challenge/challenge-3-ami/challenge-3/Views/Detail/BookDetailView.swift)**:
  - Fetched active, reactive state from `BookStore` using `currentBook` computed property to support real-time SwiftUI state changes.
  - Restricted the 'Save To Be Read' toggle action to only allow saving when the book has not been read/started (`progress == 0`, `currentPage == 0`, `!isCurrentlyReading`).
  - Added custom spring-animated, glassmorphic toast notification overlays (`toastView`) for both successful additions and warnings (when attempting to add an in-progress book).
  - Programmed automatic fade-out dismissal timers (2.5 seconds) using local UUID mapping to prevent race conditions during rapid clicks.

### 10. Dynamic Sourcing for Trending Searches
- **[SearchView.swift](file:///Users/ivy/Swift%20Challenge/challenge-3-ami/challenge-3/Views/Search/SearchView.swift)**:
  - Replaced the hardcoded trending searches array with a computed property (`trendingSearches`) that maps directly to the titles of actual books in `store.books`. This ensures all suggestions are valid, clickable, and return search results.

---

## Validation Results

### Compiler Build Test
The codebase compiles clean without warnings or errors.
- **Command**: `xcodebuild -project challenge-3.xcodeproj -scheme challenge-3 -destination 'generic/platform=iOS Simulator' clean build`
- **Result**: `** BUILD SUCCEEDED **`
