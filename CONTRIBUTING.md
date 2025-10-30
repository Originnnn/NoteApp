# 🤝 Hướng dẫn đóng góp cho Note App

Cảm ơn bạn đã quan tâm đến việc đóng góp cho dự án Note App! Chúng tôi rất hoan nghênh mọi đóng góp từ cộng đồng.

## 📋 Mục lục

- [Code of Conduct](#code-of-conduct)
- [Cách đóng góp](#cách-đóng-góp)
- [Quy trình phát triển](#quy-trình-phát-triển)
- [Coding Standards](#coding-standards)
- [Commit Messages](#commit-messages)
- [Pull Request Process](#pull-request-process)

---

## Code of Conduct

Dự án này tuân theo Code of Conduct. Bằng cách tham gia, bạn được kỳ vọng sẽ tuân thủ các quy tắc này.

### Cam kết của chúng tôi

- Tôn trọng mọi người bất kể trình độ, kinh nghiệm, hoặc background
- Chấp nhận và đánh giá cao các ý kiến đóng góp khác nhau
- Tập trung vào những gì tốt nhất cho cộng đồng
- Thể hiện sự đồng cảm với các thành viên khác

---

## Cách đóng góp

### Báo cáo lỗi (Bug Reports)

Nếu bạn tìm thấy lỗi, hãy tạo một issue mới với thông tin sau:

- **Tiêu đề rõ ràng** mô tả vấn đề
- **Mô tả chi tiết** về cách tái hiện lỗi
- **Môi trường**: Flutter version, OS, device/browser
- **Screenshots/Videos** (nếu có)
- **Expected behavior** vs **Actual behavior**
- **Code snippets** liên quan (nếu có)

**Template:**
```markdown
### Mô tả lỗi
[Mô tả ngắn gọn về lỗi]

### Các bước tái hiện
1. Mở ứng dụng
2. Nhấn vào '...'
3. Lỗi xuất hiện

### Hành vi mong đợi
[Mô tả những gì bạn mong đợi sẽ xảy ra]

### Hành vi thực tế
[Mô tả những gì thực sự xảy ra]

### Môi trường
- Flutter version: 
- Dart version:
- OS: 
- Device/Browser:

### Screenshots
[Đính kèm screenshots nếu có]
```

### Đề xuất tính năng mới (Feature Requests)

Chúng tôi luôn chào đón ý tưởng mới! Để đề xuất tính năng:

1. **Kiểm tra** xem tính năng đã được đề xuất chưa
2. **Tạo issue** mới với label `enhancement`
3. **Mô tả rõ ràng** về tính năng và lý do cần có
4. **Đính kèm mockups** hoặc wireframes (nếu có)

**Template:**
```markdown
### Tính năng đề xuất
[Mô tả ngắn gọn về tính năng]

### Vấn đề hiện tại
[Giải thích vấn đề mà tính năng này sẽ giải quyết]

### Giải pháp đề xuất
[Mô tả cách bạn muốn tính năng hoạt động]

### Lợi ích
- Lợi ích 1
- Lợi ích 2

### Mockups
[Đính kèm mockups nếu có]
```

---

## Quy trình phát triển

### 1. Fork và Clone

```bash
# Fork repository về GitHub account của bạn
# Sau đó clone về máy local

git clone https://github.com/YOUR_USERNAME/notes-app.git
cd notes-app
```

### 2. Tạo branch mới

```bash
# Luôn tạo branch từ main
git checkout main
git pull origin main

# Tạo branch với tên mô tả rõ ràng
git checkout -b feature/ten-tinh-nang
# hoặc
git checkout -b fix/ten-loi
```

**Branch naming convention:**
- `feature/` - Tính năng mới
- `fix/` - Sửa lỗi
- `docs/` - Cập nhật documentation
- `refactor/` - Refactor code
- `test/` - Thêm/sửa tests

### 3. Cài đặt dependencies

```bash
flutter pub get
```

### 4. Phát triển

- Viết code theo [Coding Standards](#coding-standards)
- Test kỹ trên nhiều thiết bị/platform
- Đảm bảo code không có lỗi lint

```bash
# Chạy lint check
flutter analyze

# Format code
flutter format .
```

### 5. Commit changes

```bash
git add .
git commit -m "feat: thêm tính năng tìm kiếm ghi chú"
```

Xem [Commit Messages](#commit-messages) để biết quy tắc commit.

### 6. Push và tạo Pull Request

```bash
git push origin feature/ten-tinh-nang
```

Sau đó tạo Pull Request trên GitHub.

---

## Coding Standards

### Dart/Flutter Guidelines

1. **Tuân theo [Effective Dart](https://dart.dev/guides/language/effective-dart)**
2. **Sử dụng const constructors** khi có thể để tối ưu performance
3. **Comments bằng tiếng Việt** để dễ hiểu với developer Việt Nam
4. **Tên biến và hàm phải rõ ràng**, không viết tắt khó hiểu
5. **Tổ chức code theo folders**: models, providers, screens, widgets, utils

### Code Style

```dart
// ✅ GOOD
class NoteProvider with ChangeNotifier {
  final List<Note> _notes = [];
  
  /// Getter để lấy danh sách ghi chú
  List<Note> get notes => [..._notes];
  
  /// Thêm ghi chú mới vào danh sách
  void addNote(String title, String content) {
    final newNote = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      content: content.trim(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    _notes.add(newNote);
    notifyListeners();
  }
}

// ❌ BAD
class np {
  List n = [];
  void add(t, c) {
    n.add(Note(DateTime.now().toString(), t, c, DateTime.now(), DateTime.now()));
  }
}
```

### Widget Organization

```dart
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
      floatingActionButton: _buildFAB(),
    );
  }

  // Private helper methods
  Widget _buildAppBar() { ... }
  Widget _buildBody() { ... }
  Widget _buildFAB() { ... }
}
```

---

## Commit Messages

### Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- `feat`: Tính năng mới
- `fix`: Sửa lỗi
- `docs`: Cập nhật documentation
- `style`: Format code, không thay đổi logic
- `refactor`: Refactor code
- `test`: Thêm/sửa tests
- `chore`: Cập nhật build tasks, package manager configs

### Examples

```bash
feat(notes): thêm tính năng tìm kiếm ghi chú

- Thêm TextField tìm kiếm trên NotesListScreen
- Implement logic filter notes theo title/content
- Thêm icon tìm kiếm trên AppBar

Closes #15

---

fix(edit): sửa lỗi không lưu được ghi chú có emoji

Lỗi xảy ra khi ghi chú chứa emoji, validator không cho phép lưu.
Fix bằng cách update regex pattern trong validation.

Fixes #23

---

docs(readme): cập nhật hướng dẫn cài đặt

- Thêm hướng dẫn cho Windows
- Cập nhật screenshots
- Thêm troubleshooting section
```

---

## Pull Request Process

### Trước khi submit PR

- [ ] Code đã được test kỹ trên ít nhất 2 platforms
- [ ] Không có lỗi lint (`flutter analyze` pass)
- [ ] Code đã được format (`flutter format .`)
- [ ] Comments/documentation đầy đủ
- [ ] Đã update README nếu cần
- [ ] Đã thêm screenshots/videos demo tính năng mới

### PR Template

```markdown
## Mô tả

[Mô tả ngắn gọn về những gì PR này thay đổi]

## Loại thay đổi

- [ ] Bug fix (non-breaking change sửa lỗi)
- [ ] New feature (non-breaking change thêm tính năng)
- [ ] Breaking change (fix hoặc feature làm thay đổi existing functionality)
- [ ] Documentation update

## Thay đổi chi tiết

- Thay đổi 1
- Thay đổi 2
- Thay đổi 3

## Screenshots/Videos

[Đính kèm screenshots hoặc video demo]

## Checklist

- [ ] Code tuân theo coding standards của project
- [ ] Đã self-review code
- [ ] Đã thêm comments cho code phức tạp
- [ ] Đã update documentation
- [ ] Không có warnings/errors mới
- [ ] Đã test trên nhiều devices/browsers

## Related Issues

Closes #[issue number]
```

### Review Process

1. **Automated checks** sẽ chạy (nếu có CI/CD setup)
2. **Code review** bởi maintainers
3. **Feedback** và yêu cầu thay đổi (nếu có)
4. **Approve và merge** sau khi pass tất cả checks

---

## Development Setup

### IDE Recommended Extensions

**VS Code:**
- Flutter
- Dart
- Error Lens
- Flutter Widget Snippets
- Pubspec Assist

**Android Studio:**
- Flutter plugin
- Dart plugin

### Useful Commands

```bash
# Chạy app
flutter run

# Hot reload (trong khi app đang chạy)
r

# Hot restart
R

# Analyze code
flutter analyze

# Format code
flutter format .

# Clean build
flutter clean

# Get dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade

# Check outdated packages
flutter pub outdated
```

---

## Questions?

Nếu bạn có câu hỏi, đừng ngại:

- Tạo [issue](https://github.com/Originnnn/notes-app/issues) với label `question`
- Liên hệ qua GitHub: [@Originnnn](https://github.com/Originnnn)

---

## Cảm ơn! 🙏

Cảm ơn bạn đã dành thời gian đọc hướng dẫn này và đóng góp cho dự án!

**Happy Coding! 🚀**
