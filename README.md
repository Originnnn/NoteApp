# 📝 Note App - Flutter Provider State Management

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)
![Provider](https://img.shields.io/badge/Provider-6.1.1-orange.svg)

Ứng dụng ghi chú đơn giản và hiện đại được xây dựng bằng Flutter với Provider để quản lý trạng thái.

[Demo](#-demo) • [Tính năng](#-tính-năng) • [Cài đặt](#-cách-chạy-ứng-dụng) • [Tài liệu](#-chi-tiết-implementation)

</div>

---

## ✨ Tính năng

- ✅ Tạo ghi chú mới với tiêu đề và nội dung
- ✏️ Chỉnh sửa ghi chú đã có
- 🗑️ Xóa ghi chú đơn lẻ hoặc xóa tất cả
- 📅 Hiển thị thời gian tạo và cập nhật
- 🔄 Cập nhật theo thời gian thực với Provider
- 💾 Lưu trữ trong bộ nhớ (RAM)
- 📱 Giao diện responsive, thân thiện người dùng
- 🎨 UI hiện đại với Material Design 3

## 🏗️ Cấu trúc Project

```
lib/
├── main.dart                    # Entry point của ứng dụng
├── models/
│   └── note.dart               # Model dữ liệu Note
├── providers/
│   └── note_provider.dart      # Provider quản lý state
└── screens/
    ├── notes_list_screen.dart  # Màn hình danh sách ghi chú
    └── note_edit_screen.dart   # Màn hình tạo/sửa ghi chú
```

## 🛠️ Công nghệ sử dụng

- **Flutter SDK**: Framework UI đa nền tảng
- **Provider**: ^6.1.1 - Quản lý state
- **intl**: ^0.18.1 - Format ngày giờ
- **Material Design 3**: Thiết kế UI hiện đại

## � Demo

<div align="center">

### Màn hình chính với danh sách ghi chú
*Hiển thị tất cả ghi chú với thời gian tạo và cập nhật*

### Màn hình tạo/chỉnh sửa ghi chú
*Form nhập liệu với validation đầy đủ*

### Empty State
*Giao diện khi chưa có ghi chú nào*

</div>

> **Lưu ý**: Bạn có thể thêm screenshots vào thư mục `screenshots/` và cập nhật đường dẫn ảnh ở đây.

---

## �🚀 Cách chạy ứng dụng

### Yêu cầu tiên quyết
- Flutter SDK đã được cài đặt ([Hướng dẫn cài đặt](https://docs.flutter.dev/get-started/install))
- Một IDE (VS Code hoặc Android Studio)
- Thiết bị/Emulator hoặc trình duyệt web

### Clone repository
```bash
git clone https://github.com/Originnnn/notes-app.git
cd notes-app
```

### Cài đặt dependencies
```bash
flutter pub get
```

### Chạy ứng dụng

#### Trên Web (Edge/Chrome):
```bash
flutter run -d edge
# hoặc
flutter run -d chrome
```

#### Trên Android:
```bash
flutter run -d android
```

#### Trên iOS:
```bash
flutter run -d ios
```

#### Trên Windows:
```bash
flutter run -d windows
```

> **Lưu ý**: Đối với Windows, cần cài đặt Visual Studio với C++ toolchain.

## 📖 Hướng dẫn sử dụng

### Tạo ghi chú mới
1. Nhấn nút **"+ Ghi chú mới"** ở góc dưới phải
2. Nhập tiêu đề và nội dung
3. Nhấn nút **✓** để lưu

### Chỉnh sửa ghi chú
1. Nhấn vào ghi chú trong danh sách
2. Chỉnh sửa tiêu đề hoặc nội dung
3. Nhấn nút **✓** để lưu thay đổi

### Xóa ghi chú
- **Xóa 1 ghi chú**: Nhấn nút 🗑️ trên card ghi chú
- **Xóa tất cả**: Nhấn nút 🗑️ trên thanh app bar

## 🎯 Các khái niệm Provider

### 1. ChangeNotifier
```dart
class NoteProvider with ChangeNotifier {
  // Khi có thay đổi, gọi notifyListeners()
  // để thông báo cho các widget đang lắng nghe
}
```

### 2. ChangeNotifierProvider
```dart
// Cung cấp provider cho toàn bộ widget tree
ChangeNotifierProvider(
  create: (context) => NoteProvider(),
  child: MaterialApp(...),
)
```

### 3. Consumer
```dart
// Lắng nghe thay đổi và rebuild widget khi cần
Consumer<NoteProvider>(
  builder: (context, noteProvider, child) {
    return Widget(...);
  },
)
```

### 4. Provider.of
```dart
// Truy cập provider mà không rebuild widget
final provider = Provider.of<NoteProvider>(context, listen: false);
```

## 📝 Chi tiết Implementation

### Model - Note
- `id`: ID duy nhất (timestamp)
- `title`: Tiêu đề ghi chú
- `content`: Nội dung ghi chú
- `createdAt`: Thời gian tạo
- `updatedAt`: Thời gian cập nhật

### Provider - NoteProvider
**State:**
- `_notes`: Danh sách ghi chú trong bộ nhớ

**Methods:**
- `addNote()`: Thêm ghi chú mới
- `updateNote()`: Cập nhật ghi chú
- `deleteNote()`: Xóa ghi chú
- `clearAllNotes()`: Xóa tất cả
- `findById()`: Tìm ghi chú theo ID

### UI Components

**NotesListScreen:**
- Hiển thị danh sách ghi chú
- Card với tiêu đề, nội dung, thời gian
- FloatingActionButton để tạo mới
- Empty state khi chưa có ghi chú

**NoteEditScreen:**
- Form nhập liệu với validation
- TextField cho tiêu đề và nội dung
- Xử lý tạo mới và chỉnh sửa
- Dialog xác nhận khi bỏ thay đổi

## 🎨 Tính năng UI/UX

- ✨ Empty state với icon và text gợi ý
- 🕐 Hiển thị thời gian tương đối (vừa xong, 5 phút trước, ...)
- ⚠️ Dialog xác nhận trước khi xóa
- 📊 Hiển thị số lượng ghi chú trên app bar
- 🎯 Validation form đầy đủ
- 💬 SnackBar thông báo sau mỗi hành động
- 🔙 Xử lý back button với WillPopScope

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1    # State management
  intl: ^0.18.1       # Internationalization & date formatting
```

## 🔍 Lưu ý

- Dữ liệu được lưu trong RAM, sẽ mất khi tắt app
- Để lưu trữ vĩnh viễn, có thể tích hợp:
  - SharedPreferences (dữ liệu nhỏ)
  - SQLite (database local)
  - Hive (NoSQL local)
  - Firebase (cloud storage)

## 📱 Yêu cầu hệ thống

- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0
- Android Studio / VS Code
- Android SDK hoặc Xcode (cho iOS)

## 🎓 Học từ project này

### Khái niệm Flutter cơ bản
1. **Provider Pattern**: Quản lý state toàn cục hiệu quả
2. **ChangeNotifier**: Thông báo thay đổi đến UI tự động
3. **Consumer Widget**: Rebuild widget khi state thay đổi
4. **Form Validation**: Kiểm tra input người dùng
5. **Navigation**: Chuyển màn hình và truyền dữ liệu
6. **Dialog**: Tương tác xác nhận với người dùng
7. **ListView.builder**: Hiển thị danh sách động
8. **TextField**: Nhập liệu nhiều dòng
9. **Date Formatting**: Format thời gian theo locale

### Best Practices
- ✅ Code được tổ chức theo folder (models, providers, screens)
- ✅ Separation of concerns (tách biệt logic và UI)
- ✅ Sử dụng const constructors để tối ưu performance
- ✅ Comments đầy đủ bằng tiếng Việt
- ✅ Material Design 3 guidelines
- ✅ Responsive và user-friendly UI

---

## 🛣️ Roadmap

- [ ] Lưu trữ dữ liệu vĩnh viễn với Hive/SQLite
- [ ] Thêm tính năng tìm kiếm ghi chú
- [ ] Phân loại ghi chú theo danh mục/tags
- [ ] Màu sắc và format text cho ghi chú
- [ ] Sync dữ liệu với Firebase
- [ ] Dark mode
- [ ] Export/Import ghi chú
- [ ] Pin/Bookmark ghi chú quan trọng
- [ ] Ghi chú với hình ảnh
- [ ] Nhắc nhở/reminder

---

## 🤝 Đóng góp

Mọi đóng góp đều được hoan nghênh! Để đóng góp:

1. Fork repository này
2. Tạo branch mới (`git checkout -b feature/AmazingFeature`)
3. Commit thay đổi (`git commit -m 'Add some AmazingFeature'`)
4. Push lên branch (`git push origin feature/AmazingFeature`)
5. Mở Pull Request

### Báo lỗi
Nếu bạn tìm thấy lỗi, vui lòng tạo [issue](https://github.com/Originnnn/notes-app/issues) với:
- Mô tả chi tiết lỗi
- Các bước để tái hiện lỗi
- Screenshots (nếu có)
- Môi trường (Flutter version, OS, device)

---

## 👨‍💻 Tác giả

**Originnnn**
- GitHub: [@Originnnn](https://github.com/Originnnn)

---

## 🙏 Cảm ơn

- [Flutter Team](https://flutter.dev/) - Framework tuyệt vời
- [Provider Package](https://pub.dev/packages/provider) - State management đơn giản
- [Material Design](https://m3.material.io/) - Design system
- Cộng đồng Flutter Việt Nam

---

## 📄 License

Dự án này được phát hành dưới MIT License - xem file [LICENSE](LICENSE) để biết thêm chi tiết.

```
MIT License

Copyright (c) 2025 Originnnn

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

<div align="center">

### ⭐ Nếu project này hữu ích, hãy cho một Star nhé! ⭐

**Made with ❤️ and Flutter**

**Chúc bạn học Flutter vui vẻ! 🚀**

</div>
