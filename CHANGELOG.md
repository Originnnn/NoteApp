# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-10-30

### 🎉 Initial Release

#### ✨ Added
- **Core Features**
  - Create new notes with title and content
  - Edit existing notes in real-time
  - Delete individual notes with confirmation dialog
  - Delete all notes with batch operation
  - Display notes sorted by creation date (newest first)
  
- **State Management**
  - Implemented Provider pattern with ChangeNotifier
  - Real-time UI updates when notes change
  - Efficient state management across app
  
- **UI/UX**
  - Material Design 3 implementation
  - Responsive layout for all screen sizes
  - Empty state with helpful guidance
  - Floating action button for quick note creation
  - Card-based note display with preview
  - Time-relative formatting (e.g., "5 minutes ago", "Yesterday")
  - Timestamp tracking (created and updated time)
  
- **Form & Validation**
  - TextField for title and multi-line content
  - Form validation (require title or content)
  - Back button handling with unsaved changes prompt
  - SnackBar notifications for user actions
  
- **Navigation**
  - Seamless navigation between list and edit screens
  - Data passing between screens
  - Custom route transitions
  
- **Developer Experience**
  - Clean code architecture (models, providers, screens)
  - Comprehensive Vietnamese comments
  - Proper folder structure
  - Reusable components
  - Const constructors for performance

#### 📝 Documentation
- Comprehensive README with setup instructions
- Detailed code comments in Vietnamese
- Architecture documentation
- Contributing guidelines

#### 🛠️ Technical Stack
- Flutter SDK 3.0+
- Provider ^6.1.1 for state management
- intl ^0.18.1 for date formatting
- Material Design 3

#### 🌐 Platform Support
- ✅ Android
- ✅ iOS
- ✅ Web (Chrome, Edge, Safari, Firefox)
- ✅ Windows (requires Visual Studio)
- ✅ macOS
- ✅ Linux

---

## [Unreleased]

### 🚀 Planned Features
- [ ] Persistent storage with Hive/SQLite
- [ ] Search functionality
- [ ] Categories/Tags for notes
- [ ] Rich text formatting
- [ ] Firebase sync
- [ ] Dark mode support
- [ ] Export/Import notes
- [ ] Pin/Bookmark important notes
- [ ] Notes with images
- [ ] Reminders

### 🐛 Known Issues
- None at this time

---

## Version History

### Version Numbering
We use [Semantic Versioning](https://semver.org/):
- **MAJOR** version for incompatible API changes
- **MINOR** version for new functionality in a backwards compatible manner
- **PATCH** version for backwards compatible bug fixes

### Legend
- 🎉 Initial Release
- ✨ Added - New features
- 🔧 Changed - Changes in existing functionality
- 🗑️ Deprecated - Soon-to-be removed features
- ❌ Removed - Removed features
- 🐛 Fixed - Bug fixes
- 🔒 Security - Security fixes
- 📝 Documentation - Documentation updates
- ⚡ Performance - Performance improvements

---

**Note**: This is the first release of the project. Future updates will be documented here with detailed changelogs.
