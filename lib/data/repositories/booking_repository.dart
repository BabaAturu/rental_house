import '../models/booking_model.dart';
import '../sources/firestore_service.dart';

class BookingRepository {
  final FirestoreService _firestoreService;

  BookingRepository(this._firestoreService);

  Stream<List<BookingModel>> getRenterBookings(String renterId) {
    return _firestoreService.collectionStream(
      path: 'bookings',
      builder: (data, id) => BookingModel.fromMap(data, id),
      queryBuilder: (query) => query.where('renterId', isEqualTo: renterId),
    );
  }

  Stream<List<BookingModel>> getOwnerBookings(String ownerId) {
    return _firestoreService.collectionStream(
      path: 'bookings',
      builder: (data, id) => BookingModel.fromMap(data, id),
      queryBuilder: (query) => query.where('ownerId', isEqualTo: ownerId),
    );
  }

  Future<void> createBooking(BookingModel booking) async {
    await _firestoreService.setData(
      path: 'bookings/${booking.id}',
      data: booking.toMap(),
    );
  }

  Future<void> updateBookingStatus(String bookingId, String status) async {
    await _firestoreService.updateData(
      path: 'bookings/$bookingId',
      data: {'status': status},
    );
  }
}
