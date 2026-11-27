# Notes App 📝

A simple and lightweight note-taking application built with **Flutter** and **SQLite**. It allows users to create, view, edit, and delete notes while keeping their data stored locally on the device.

## ✨ Features

- **Create Notes:** Add new notes with a title and content.
- **View Notes:** Display all saved notes on the home screen.
- **Edit Notes:** Update existing notes whenever needed.
- **Delete Notes:** Remove notes that are no longer needed.
- **Local Data Storage:** Store notes locally using SQLite, so data remains available after closing the app.
- **Simple UI:** Clean and straightforward interface for easy note management.

## 🛠️ Technologies & Packages

- **Flutter & Dart** – Application development.
- **SQLite (sqflite)** – Local database management.
- **Path** – Database file path handling.
- **Material Design** – User interface components.


## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/Yomna254/Notes-App.git
   ```

2. Navigate to the project directory:

   ```bash
   cd Notes-App
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## 💾 Data Storage

The application uses a local SQLite database named `notes.db`.

Each note contains:
- `id`: Unique identifier.
- `title`: Note title.
- `content`: Note content.

The database supports the following operations:
- Insert a new note.
- Retrieve all notes.
- Update an existing note.
- Delete a note.

## 👩‍💻 Author

**Yomna Mohamed**

- GitHub: [Yomna254](https://github.com/Yomna254)

---

*Built with Flutter 💙*
