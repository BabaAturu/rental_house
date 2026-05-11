import '../models/house_model.dart';
import '../sources/firestore_service.dart';

class HouseRepository {
  final FirestoreService _firestoreService;

  HouseRepository(this._firestoreService);

  Stream<List<HouseModel>> getHouses() {
    return _firestoreService.collectionStream(
      path: 'houses',
      builder: (data, id) => HouseModel.fromMap(data, id),
      queryBuilder: (query) => query.where('isAvailable', isEqualTo: true),
    );
  }

  Future<HouseModel?> getHouseById(String houseId) async {
    try {
      return await _firestoreService.getDocument(
        path: 'houses/$houseId',
        builder: (data, id) => HouseModel.fromMap(data, id),
      );
    } catch (e) {
      return null;
    }
  }

  Stream<List<HouseModel>> getOwnerHouses(String ownerId) {
    return _firestoreService.collectionStream(
      path: 'houses',
      builder: (data, id) => HouseModel.fromMap(data, id),
      queryBuilder: (query) => query.where('ownerId', isEqualTo: ownerId),
    );
  }

  Future<void> addHouse(HouseModel house) async {
    await _firestoreService.setData(
      path: 'houses/${house.id}',
      data: house.toMap(),
    );
  }

  Future<void> updateHouse(HouseModel house) async {
    await _firestoreService.updateData(
      path: 'houses/${house.id}',
      data: house.toMap(),
    );
  }

  Future<void> deleteHouse(String houseId) async {
    await _firestoreService.deleteData(path: 'houses/$houseId');
  }
}
