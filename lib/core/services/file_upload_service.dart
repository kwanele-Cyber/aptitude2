import 'dart:convert';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class FileUploadService {
  final ImagePicker _picker = ImagePicker();

  Future<String?> pickAndConvertToBase64({required ImageSource source}) async {
    final XFile? image = await _picker.pickImage(
      source: source,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 70,
    );
    if (image == null) return null;

    final bytes = await image.readAsBytes();
    final base64String = base64Encode(bytes);
    final mimeType = _mimeType(image.name);

    return 'data:$mimeType;base64,$base64String';
  }

  String _mimeType(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'webp':
        return 'image/webp';
      default:
        return 'image/jpeg';
    }
  }
}
