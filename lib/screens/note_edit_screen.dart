import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/note.dart';
import '../providers/note_provider.dart';

/// Màn hình tạo mới hoặc chỉnh sửa ghi chú
class NoteEditScreen extends StatefulWidget {
  final Note? note; // null nếu tạo mới, có giá trị nếu chỉnh sửa

  const NoteEditScreen({super.key, this.note});

  @override
  State<NoteEditScreen> createState() => _NoteEditScreenState();
}

class _NoteEditScreenState extends State<NoteEditScreen> {
  // Controllers để quản lý input từ TextField
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isEditing = false; // Trạng thái đang chỉnh sửa hay tạo mới
  bool _hasChanges = false; // Theo dõi xem có thay đổi nào chưa

  @override
  void initState() {
    super.initState();
    
    // Nếu đang chỉnh sửa, load dữ liệu ghi chú vào controllers
    if (widget.note != null) {
      _isEditing = true;
      _titleController.text = widget.note!.title;
      _contentController.text = widget.note!.content;
    }

    // Lắng nghe thay đổi để track _hasChanges
    _titleController.addListener(_onTextChanged);
    _contentController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    if (!_hasChanges) {
      setState(() {
        _hasChanges = true;
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // Xử lý khi người dùng nhấn nút back
      canPop: !_hasChanges,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) {
          return;
        }
        final bool shouldPop = await _showDiscardDialog() ?? false;
        if (context.mounted && shouldPop) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_isEditing ? 'Chỉnh sửa ghi chú' : 'Ghi chú mới'),
          elevation: 0,
          actions: [
            // Nút lưu ghi chú
            IconButton(
              icon: const Icon(Icons.check),
              tooltip: 'Lưu',
              onPressed: _saveNote,
            ),
          ],
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              // TextField cho tiêu đề
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Tiêu đề',
                  hintText: 'Nhập tiêu đề ghi chú...',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.title),
                ),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textCapitalization: TextCapitalization.sentences,
                validator: (value) {
                  // Validation: Yêu cầu có tiêu đề hoặc nội dung
                  if ((value == null || value.trim().isEmpty) && 
                      _contentController.text.trim().isEmpty) {
                    return 'Vui lòng nhập tiêu đề hoặc nội dung';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // TextField cho nội dung
              TextFormField(
                controller: _contentController,
                decoration: const InputDecoration(
                  labelText: 'Nội dung',
                  hintText: 'Nhập nội dung ghi chú...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: null, // Cho phép nhiều dòng
                minLines: 10,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),
              // Thông tin hướng dẫn
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.blue[700], size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Nhấn nút ✓ ở trên để lưu ghi chú',
                        style: TextStyle(
                          color: Colors.blue[700],
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Hiển thị thông tin thời gian nếu đang chỉnh sửa
              if (_isEditing && widget.note != null) ...[
                _buildInfoCard(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Widget hiển thị thông tin ghi chú (thời gian tạo, cập nhật)
  Widget _buildInfoCard() {
    final note = widget.note!;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Thông tin ghi chú',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Text(
                'Tạo: ${_formatFullDateTime(note.createdAt)}',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.edit, size: 14, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Text(
                'Sửa: ${_formatFullDateTime(note.updatedAt)}',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Format đầy đủ ngày giờ
  String _formatFullDateTime(DateTime dateTime) {
    return '${dateTime.day.toString().padLeft(2, '0')}/'
        '${dateTime.month.toString().padLeft(2, '0')}/'
        '${dateTime.year} '
        '${dateTime.hour.toString().padLeft(2, '0')}:'
        '${dateTime.minute.toString().padLeft(2, '0')}';
  }

  /// Lưu ghi chú
  void _saveNote() {
    // Validate form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    // Kiểm tra nếu cả hai đều rỗng
    if (title.isEmpty && content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Vui lòng nhập tiêu đề hoặc nội dung'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final provider = Provider.of<NoteProvider>(context, listen: false);

    if (_isEditing) {
      // Cập nhật ghi chú đã có
      provider.updateNote(widget.note!.id, title, content);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Đã cập nhật ghi chú'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      // Thêm ghi chú mới
      provider.addNote(title, content);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Đã tạo ghi chú mới'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    }

    // Quay lại màn hình trước
    Navigator.pop(context);
  }

  /// Hiển thị dialog xác nhận bỏ thay đổi
  Future<bool?> _showDiscardDialog() {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bỏ thay đổi?'),
        content: const Text('Bạn có thay đổi chưa được lưu. Bạn có muốn bỏ các thay đổi này?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Tiếp tục chỉnh sửa'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Bỏ thay đổi'),
          ),
        ],
      ),
    );
  }
}
