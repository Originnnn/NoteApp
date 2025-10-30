import 'package:flutter/foundation.dart';
import '../models/note.dart';

/// Provider quản lý trạng thái của danh sách ghi chú
/// Sử dụng ChangeNotifier để thông báo thay đổi đến UI
class NoteProvider with ChangeNotifier {
  // Danh sách ghi chú được lưu trong bộ nhớ
  final List<Note> _notes = [];

  /// Getter để lấy danh sách ghi chú (đã sắp xếp theo thời gian tạo mới nhất)
  List<Note> get notes {
    return [..._notes]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  /// Getter để lấy số lượng ghi chú
  int get notesCount => _notes.length;

  /// Tìm ghi chú theo ID
  Note? findById(String id) {
    try {
      return _notes.firstWhere((note) => note.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Thêm ghi chú mới
  /// Tạo ID duy nhất dựa trên timestamp
  void addNote(String title, String content) {
    final newNote = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      content: content.trim(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    _notes.add(newNote);
    notifyListeners(); // Thông báo cho UI cập nhật
  }

  /// Cập nhật ghi chú đã có
  void updateNote(String id, String title, String content) {
    final noteIndex = _notes.indexWhere((note) => note.id == id);
    
    if (noteIndex >= 0) {
      _notes[noteIndex] = _notes[noteIndex].copyWith(
        title: title.trim(),
        content: content.trim(),
        updatedAt: DateTime.now(),
      );
      notifyListeners(); // Thông báo cho UI cập nhật
    }
  }

  /// Xóa ghi chú theo ID
  void deleteNote(String id) {
    _notes.removeWhere((note) => note.id == id);
    notifyListeners(); // Thông báo cho UI cập nhật
  }

  /// Xóa tất cả ghi chú
  void clearAllNotes() {
    _notes.clear();
    notifyListeners();
  }
}
