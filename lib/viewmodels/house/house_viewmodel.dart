import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/models/house_model.dart';
import '../../data/repositories/house_repository.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/sources/storage_service.dart';

class HouseViewModel extends ChangeNotifier {
  final HouseRepository _houseRepository;
  final StorageService _storageService;
  final AuthRepository _authRepository;

  HouseViewModel(this._houseRepository, this._storageService, this._authRepository);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Stream<List<HouseModel>> get houses => _houseRepository.getHouses();

  Stream<List<HouseModel>> get ownerHouses {
    final user = _authRepository.currentUser;
    if (user != null) {
      return _houseRepository.getOwnerHouses(user.uid);
    }
    return Stream.value([]);
  }

  /// ቤትን ለማስተካከል ያገለግላል። አዳዲስ ምስሎች (newImageFiles) ካሉ XFile በመጠቀም ይሰቅላል።
  Future<bool> updateHouse(HouseModel house, {List<XFile>? newImageFiles}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      List<String> imageUrls = List.from(house.imageUrls);
      
      if (newImageFiles != null && newImageFiles.isNotEmpty) {
        for (int i = 0; i < newImageFiles.length; i++) {
          final String fileName = 'upd_${DateTime.now().millisecondsSinceEpoch}_$i.jpg';
          final String path = 'houses/${house.id}/$fileName';
          // StorageService አሁን XFile ይቀበላል
          final String downloadUrl = await _storageService.uploadFile(newImageFiles[i], path);
          imageUrls.add(downloadUrl);
        }
      }

      await _houseRepository.updateHouse(house.copyWith(imageUrls: imageUrls));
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

  Future<bool> deleteHouse(String houseId) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _houseRepository.deleteHouse(houseId);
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
