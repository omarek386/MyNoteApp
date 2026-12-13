<div align="center">

<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:21384A,55:396685,100:79ADAD&height=210&section=header&text=MyNoteApp&fontSize=56&fontColor=ffffff&fontAlignY=38&desc=Offline-First%20Flutter%20Note-Taking%20App%20%C2%B7%20SQLite%20%26%20GetX&descAlignY=60&descSize=18&descColor=E6F2F2" alt="MyNoteApp Banner" />

<br />

[![Flutter](https://img.shields.io/badge/Flutter-%3E%3D3.22.0-396685?style=for-the-badge&logo=flutter&logoColor=79ADAD&labelColor=21384A)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.4.1%20--%204.0.0-396685?style=for-the-badge&logo=dart&logoColor=79ADAD&labelColor=21384A)](https://dart.dev)
[![GetX](https://img.shields.io/badge/State-GetX%204.6-79ADAD?style=for-the-badge&logo=flutter&logoColor=79ADAD&labelColor=21384A)](https://pub.dev/packages/get)
[![SQLite](https://img.shields.io/badge/Database-SQLite%20%28sqflite%29-396685?style=for-the-badge&logo=sqlite&logoColor=79ADAD&labelColor=21384A)](https://pub.dev/packages/sqflite)
[![Version](https://img.shields.io/badge/Version-1.0.2%2B1-79ADAD?style=for-the-badge&labelColor=21384A)](pubspec.yaml)

<br />

<p>
  <a href="#overview">Overview</a> &nbsp;·&nbsp;
  <a href="#features">Features</a> &nbsp;·&nbsp;
  <a href="#screenshots">Screenshots</a> &nbsp;·&nbsp;
  <a href="#tech-stack">Tech Stack</a> &nbsp;·&nbsp;
  <a href="#architecture">Architecture</a> &nbsp;·&nbsp;
  <a href="#getting-started">Getting Started</a> &nbsp;·&nbsp;
  <a href="#project-structure">Project Structure</a>
</p>

</div>

---

## Overview

**MyNoteApp** *(Android app label: **Omar Notes**, Material app title: **Notes App**)* is a lightweight, offline-first note-taking application built with **Flutter**, **GetX**, and local **SQLite** storage (`sqflite`).

It provides a straightforward, distraction-free workflow for writing and managing notes on-device—featuring a 2-column staggered masonry grid, real-time keyword search, automatic word and character counting, creation and edit timestamps, native OS sharing, and a Lottie-animated empty state.

> [!NOTE]
> All notes are stored locally in an on-device SQLite database (`notes.db`) inside the application documents directory. No account, backend server, or internet connection is required.

---

## Features

Every capability below reflects what is directly implemented in [`lib/`](lib/):

| Category | Capability | Implementation Details |
| :--- | :--- | :--- |
| **Create Notes** | Title & multi-line body editor | Validates against empty submissions with a GetX snackbar (`"Please fill in all fields"`). Automatically assigns the fallback title `'لا يوجد عنوان'` when content is entered without a title. Prompts a `Save` / `Discard` confirmation dialog on back navigation (`AddNewNotePage`). |
| **Browse Notes** | 2-column staggered masonry grid | Displays note cards with titles (up to 2 lines with ellipsis), content previews (up to 6 lines), and `timeEdited` timestamps (`HomePage` / `NoteView`). |
| **Empty State** | Lottie vector animation | Renders [`assets/note.json`](assets/note.json) with a `"You don't have any Notes"` prompt whenever the local database has no entries (`LoadingView`). |
| **View & Stats** | Selectable details view & metadata sheet | Displays `SelectableText` for both title and content inside a scrollable view (`DetailsPage`) with the `Last Edited` timestamp. The overflow bottom sheet shows the `Created` timestamp, `Content Word Count`, and `Content Character Count`. |
| **Edit Notes** | In-place updates with dirty-check dialog | Pre-fills existing title and body (`EditPage`), recalculates word/character counts and `timeEdited` while preserving `timeCreated`, and prompts `Save` / `Discard` on back press only if changes were made. |
| **Delete Notes** | Single-note & bulk deletion | Delete an individual note via long-press on the home grid or from the Details bottom sheet (with confirmation dialog). Remove all notes at once from the AppBar overflow menu (`Delete All`). |
| **Live Search** | Real-time keyword filtering | Case-insensitive search across note titles and contents powered by Flutter's `SearchDelegate` (`SearchBarDddd`), displaying matches in a 2-column staggered grid with a clear-query button. |
| **Share Notes** | Native OS share sheet | Shares a note's title and content through the platform share dialog (`share` package). |
| **Offline Storage** | Local SQLite persistence | Persists all notes and text statistics in `notes.db` (schema version `5`, table `notes`) using `sqflite` and `path_provider`. |
| **Orientation** | Portrait-locked UX | Locks screen orientation to `portraitUp` and `portraitDown` at startup (`lib/main.dart`). |

---

## Screenshots

<div align="center">

<table>
  <tr>
    <td align="center" width="33%">
      <img src="https://github.com/user-attachments/assets/e9cbc9d5-b536-4bd9-b1e1-e6b294921d4f" width="230" alt="Empty State with Lottie Animation" /><br />
      <sub><b>Empty State (Lottie)</b></sub>
    </td>
    <td align="center" width="33%">
      <img src="https://github.com/user-attachments/assets/dded3091-2606-4e5c-9a4b-464f33d1e009" width="230" alt="Home Screen Staggered Notes Grid" /><br />
      <sub><b>Home — Staggered Grid</b></sub>
    </td>
    <td align="center" width="33%">
      <img src="https://github.com/user-attachments/assets/ea5d562d-d6c7-4af4-855b-bdec78e304b2" width="230" alt="Add New Note Screen" /><br />
      <sub><b>Add New Note</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="https://github.com/user-attachments/assets/41c29f07-33cb-4fa7-b5cd-90a5166099a4" width="230" alt="Note Details Screen" /><br />
      <sub><b>Note Details</b></sub>
    </td>
    <td align="center" width="33%">
      <img src="https://github.com/user-attachments/assets/310f2ae2-b989-46f7-a659-fb165ddd622e" width="230" alt="Note Details Bottom Sheet with Word and Character Counts" /><br />
      <sub><b>Details Sheet &amp; Stats</b></sub>
    </td>
    <td align="center" width="33%">
      <img src="https://github.com/user-attachments/assets/1d3c9d37-e328-4908-8307-46467ee0a9ba" width="230" alt="Live Keyword Search Results" /><br />
      <sub><b>Live Keyword Search</b></sub>
    </td>
  </tr>
</table>

</div>

---

## Tech Stack

Dependencies and tooling defined in [`pubspec.yaml`](pubspec.yaml) and [`pubspec.lock`](pubspec.lock):

| Layer | Technology | Version Constraint | Role in Project |
| :--- | :--- | :--- | :--- |
| **Framework** | Flutter (Material Design) | `>=3.22.0` | Cross-platform UI toolkit |
| **Language** | Dart | `>=3.4.1 <4.0.0` | Application language |
| **State & Navigation** | [`get`](https://pub.dev/packages/get) | `^4.6.6` | `GetMaterialApp`, `GetxController`, `GetBuilder`, route navigation, dialogs, snackbars, and bottom sheets |
| **Local Database** | [`sqflite`](https://pub.dev/packages/sqflite) | `^2.3.3+1` | On-device SQLite CRUD storage (`notes.db`) |
| **Filesystem & Paths** | [`path_provider`](https://pub.dev/packages/path_provider) & [`path`](https://pub.dev/packages/path) | `^2.1.3` / `^1.9.0` | Resolves the application documents directory and joins database file paths |
| **Layout** | [`staggered_grid_view_flutter`](https://pub.dev/packages/staggered_grid_view_flutter) | `^0.0.4` | 2-column masonry note cards on home and search screens |
| **Animations** | [`lottie`](https://pub.dev/packages/lottie) | `^3.1.2` | Renders [`assets/note.json`](assets/note.json) in the empty state view |
| **Date Formatting** | [`intl`](https://pub.dev/packages/intl) | `^0.19.0` | Formats `timeCreated` and `timeEdited` as `MMM dd yyy  HH:mm:ss` |
| **Text Statistics** | [`string_stats`](https://pub.dev/packages/string_stats) | `^0.1.0` | Computes `wordCount` and `charCount` on note save and edit |
| **Native Sharing** | [`share`](https://pub.dev/packages/share) | `^2.0.4` | Shares note title and content via the OS share sheet |
| **Icons** | [`cupertino_icons`](https://pub.dev/packages/cupertino_icons) | `^1.0.6` | Cupertino icon font assets |
| **Dev Tooling** | [`flutter_lints`](https://pub.dev/packages/flutter_lints) & [`flutter_launcher_icons`](https://pub.dev/packages/flutter_launcher_icons) | `^3.0.0` / `^0.13.1` | Static lint rules ([`analysis_options.yaml`](analysis_options.yaml)) and Android app icon generation |

---

## Architecture

MyNoteApp follows a clean **MVC (Model–View–Controller)** pattern backed by a dedicated local SQLite service layer:

```mermaid
flowchart TB
    subgraph Views["Views  (lib/views/)"]
        direction LR
        HP["HomePage<br/>NoteView · LoadingView · popUpMenu"]
        AN["AddNewNotePage"]
        DP["DetailsPage"]
        EP["EditPage"]
        SB["SearchBarDddd<br/>(SearchDelegate)"]
    end

    subgraph Controller["Controller  (lib/controller/)"]
        NC["NotesController<br/>(GetxController)<br/>• CRUD orchestration<br/>• intl timestamps<br/>• string_stats metrics<br/>• share sheet"]
    end

    subgraph Data["Data & Model"]
        direction LR
        DB["MySqlDatabaseService<br/>(lib/controller/database_service.dart)"]
        NM["Note Model<br/>(lib/model/note_model.dart)"]
        SQL[("SQLite<br/>notes.db (v5)")]
    end

    Views -->|"user actions &<br/>GetBuilder rebuilds"| NC
    NC -->|"CRUD calls"| DB
    NC -.->|"serializes / maps"| NM
    DB -->|"sqflite queries"| SQL
    DB -.->|"toMap() / Note()"| NM

    style Views fill:#21384A,stroke:#79ADAD,stroke-width:1.5px,color:#ffffff
    style Controller fill:#21384A,stroke:#79ADAD,stroke-width:1.5px,color:#ffffff
    style Data fill:#21384A,stroke:#79ADAD,stroke-width:1.5px,color:#ffffff
    style HP fill:#396685,stroke:#79ADAD,color:#ffffff
    style AN fill:#396685,stroke:#79ADAD,color:#ffffff
    style DP fill:#396685,stroke:#79ADAD,color:#ffffff
    style EP fill:#396685,stroke:#79ADAD,color:#ffffff
    style SB fill:#396685,stroke:#79ADAD,color:#ffffff
    style NC fill:#396685,stroke:#79ADAD,color:#ffffff
    style DB fill:#396685,stroke:#79ADAD,color:#ffffff
    style NM fill:#396685,stroke:#79ADAD,color:#ffffff
    style SQL fill:#79ADAD,stroke:#21384A,color:#21384A
```

### Layer Breakdown

- **Model ([`lib/model/note_model.dart`](lib/model/note_model.dart))**: Defines the `Note` entity and `toMap()` serialization for SQLite writes.
- **Database Service ([`lib/controller/database_service.dart`](lib/controller/database_service.dart))**: `MySqlDatabaseService` lazily opens `notes.db` in the application documents directory and exposes `addNote`, `getNotesList`, `updateNote`, `deleteNote`, and `deleteAllNotes`.
- **Controller ([`lib/controller/notes_controller.dart`](lib/controller/notes_controller.dart))**: `NotesController` (`GetxController`) is registered via `Get.put(NotesController())` in `HomePage` and accessed across screens via `Get.find()`. It loads notes on `onInit()`, manages `TextEditingController` instances, computes word/character stats and formatted timestamps, invokes native sharing, and triggers UI updates via `update()`.
- **Views ([`lib/views/`](lib/views/))**: Stateless Material screens reactive through `GetBuilder<NotesController>` and navigated via GetX (`Get.to`, `Get.back`, `Get.offAll`).

### SQLite Schema (`notes.db`, version `5`, table `notes`)

| Column | SQL Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `INTEGER` | `PRIMARY KEY` | Auto-assigned unique note identifier |
| `title` | `TEXT` | `NOT NULL` | Note title (defaults to `'لا يوجد عنوان'` if omitted on create) |
| `content` | `TEXT` | `NOT NULL` | Multi-line note body |
| `timeCreated` | `TEXT` | `NOT NULL` | Creation timestamp (`MMM dd yyy  HH:mm:ss`) |
| `timeEdited` | `TEXT` | `NOT NULL` | Last-edited timestamp (`MMM dd yyy  HH:mm:ss`) |
| `contentWordCount` | `INTEGER` | `NOT NULL` | Word count computed from `content` via `string_stats` |
| `contentCharCount` | `INTEGER` | `NOT NULL` | Character count computed from `content` via `string_stats` |

---

## Getting Started

### Prerequisites

- **Flutter SDK** `>=3.22.0`
- **Dart SDK** `>=3.4.1 <4.0.0`
- An **Android** or **iOS** emulator/device (recommended, as `sqflite` and `share` target native mobile platforms)

### Installation & Run

1. **Clone the repository**

   ```bash
   git clone https://github.com/omarek386/MyNoteApp.git
   cd MyNoteApp
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the application**

   ```bash
   flutter run
   ```

### Useful Commands

```bash
# Run static analysis using analysis_options.yaml (flutter_lints)
flutter analyze

# Regenerate Android launcher icons from assets/
dart run flutter_launcher_icons
```

---

## Project Structure

```text
MyNoteApp/
├── assets/
│   ├── Note app icon with Khalifa signature (2).png   # Source image for Android launcher icon
│   └── note.json                                      # Lottie animation for empty state
├── lib/
│   ├── main.dart                                      # App entry point, orientation lock, GetMaterialApp & theme
│   ├── model/
│   │   └── note_model.dart                            # Note data model & toMap() serializer
│   ├── controller/
│   │   ├── database_service.dart                      # SQLite (sqflite) CRUD service (notes.db)
│   │   └── notes_controller.dart                      # GetxController for state, stats, timestamps & sharing
│   └── views/
│       ├── home_page.dart                             # HomePage, NoteView masonry grid, LoadingView & Delete All menu
│       ├── add_new_note_page.dart                     # Note creation screen & unsaved-exit dialog
│       ├── details_page.dart                          # Selectable note viewer & metadata/actions bottom sheet
│       ├── ediet_view.dart                            # Note editing screen (EditPage) & dirty-check dialog
│       └── search_bar.dart                            # Real-time SearchDelegate (SearchBarDddd)
├── android/                                           # Android host project (label: "Omar Notes")
├── ios/                                               # iOS host project
├── linux/                                             # Linux host scaffold
├── macos/                                             # macOS host scaffold
├── web/                                               # Web host scaffold
├── windows/                                           # Windows host scaffold
├── analysis_options.yaml                              # Dart analyzer & flutter_lints configuration
├── pubspec.yaml                                       # Dependencies, assets & flutter_icons config
└── pubspec.lock                                       # Locked dependency & SDK versions
```

---

<div align="center">

<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:79ADAD,45:396685,100:21384A&height=110&section=footer" alt="MyNoteApp Footer" />

</div>
