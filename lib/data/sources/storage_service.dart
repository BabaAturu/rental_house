import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// XFileን በመጠቀም ለሁለቱም (Web & Mobile) የሚሰራ የፋይል መረጃን ይሰቅላል።
  Future<String> uploadFile(XFile file, String path) async {
    final ref = _storage.ref().child(path);

    if (kIsWeb) {
      // ለዌብ በ bytes መልክ እንሰቅላለን
      final Uint8List data = await file.readAsBytes();
      await ref.putData(data);
    } else {
      // ለሞባይል Fileን በመጠቀም እንሰቅላለን
      await ref.putFile(File(file.path));
    }

    return await ref.getDownloadURL();
  }

  Future<void> deleteFile(String url) async {
    final ref = _storage.refFromURL(url);
    await ref.delete();
  }
}
