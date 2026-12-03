import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_picker_android/image_picker_android.dart';

import '../../../shared/services/chat_service.dart';
import '../widgets/android_chat_image_source_sheet.dart';
import '../widgets/gallery_picker_screen.dart';

class ChatImagePicker {
  const ChatImagePicker();

  /// Returns a picked photo or camera capture without changing the composer.
  Future<PickedChatImage?> pick(BuildContext context) async {
    if (kIsWeb) {
      return _read(await ImagePicker().pickImage(source: ImageSource.gallery));
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      final source = await showAndroidChatImageSourceSheet(context);
      if (source == null || !context.mounted) return null;
      if (source == ImageSource.camera) {
        return _read(
          await ImagePicker().pickImage(
            source: ImageSource.camera,
            imageQuality: 88,
            maxWidth: 2400,
          ),
        );
      }
      // Opt in for this chat action only; the profile picker keeps its default.
      // AndroidX falls back to the system document picker where Photo Picker
      // isn't available, granting access only to the selected item.
      final picker = ImagePickerAndroid()..useAndroidPhotoPicker = true;
      return _read(await picker.getImage(source: ImageSource.gallery));
    }
    final file = await showGalleryPickerSheet(context);
    if (file == null) return null;
    final bytes = await file.readAsBytes();
    if (bytes.isEmpty) return null;
    return PickedChatImage(
      bytes: bytes,
      mimeType: _mimeTypeFromName(file.path),
      fileName: file.uri.pathSegments.last,
    );
  }

  Future<PickedChatImage?> _read(XFile? file) async {
    if (file == null) return null;
    final bytes = await file.readAsBytes();
    if (bytes.isEmpty) return null;
    return PickedChatImage(
      bytes: bytes,
      mimeType: file.mimeType ?? _mimeTypeFromName(file.name),
      fileName: file.name,
    );
  }
}

String _mimeTypeFromName(String name) {
  final lower = name.toLowerCase();
  if (lower.endsWith('.png')) return 'image/png';
  if (lower.endsWith('.webp')) return 'image/webp';
  if (lower.endsWith('.gif')) return 'image/gif';
  return 'image/jpeg';
}

final chatImagePickerProvider = Provider<ChatImagePicker>(
  (ref) => const ChatImagePicker(),
);
