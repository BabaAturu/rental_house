import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/house_model.dart';
import '../../data/repositories/house_repository.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/sources/storage_service.dart';

/// አዲስ ቤት ለመጨመር የሚያገለግል ViewModel።
class AddHouseViewModel extends ChangeNotifier {
  final HouseRepository _houseRepository;
  final StorageService _storageService;
  AuthRepository _authRepository;

  AddHouseViewModel(this._houseRepository, this._storageService, this._authRepository);

  /// AuthRepository ሲቀየር መረጃውን ለማደስ (ለ ProxyProvider)
  void updateAuthRepo(AuthRepository authRepo) {
    _authRepository = authRepo;
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<bool> addHouse({
    required String title,
    required String description,
    required String address,
    required double price,
    required String category,
    required int bedrooms,
    required int bathrooms,
    required List<XFile> imageFiles,
    double? latitude,
    double? longitude,
  }) async {
    // በቀጥታ ከ FirebaseAuth ለማረጋገጥ እንሞክር (ለዌብ ይበልጥ አስተማማኝ ነው)
    final user = FirebaseAuth.instance.currentUser;
    
    if (user == null) {
      _errorMessage = "User not logged in. Please try to log out and log in again.";
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final String houseId = const Uuid().v4(); 
      List<String> imageUrls = [];

      for (int i = 0; i < imageFiles.length; i++) {
        final String fileName = 'image_$i.jpg';
        final String path = 'houses/$houseId/$fileName';
        final String downloadUrl = await _storageService.uploadFile(imageFiles[i], path);
        imageUrls.add(downloadUrl);
      }

      final newHouse = HouseModel(
        id: houseId,
        ownerId: user.uid,
        title: title,
        description: description,
        address: address,
        price: price,
        imageUrls: imageUrls,
        bedrooms: bedrooms,
        bathrooms: bathrooms,
        category: category,
        isAvailable: true,
        latitude: latitude,
        longitude: longitude,
      );

      await _houseRepository.addHouse(newHouse);
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
