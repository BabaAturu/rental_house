import 'package:flutter/material.dart';
import '../../data/models/booking_model.dart';
import '../../data/repositories/booking_repository.dart';

class BookingViewModel extends ChangeNotifier {
  final BookingRepository _bookingRepository;

  BookingViewModel(this._bookingRepository);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<BookingModel> _bookings = [];
  List<BookingModel> get bookings => _bookings;

  Stream<List<BookingModel>> getRenterBookings(String renterId) {
    return _bookingRepository.getRenterBookings(renterId);
  }

  Stream<List<BookingModel>> getOwnerBookings(String ownerId) {
    return _bookingRepository.getOwnerBookings(ownerId);
  }

  Future<bool> createBooking(BookingModel booking) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _bookingRepository.createBooking(booking);
      _bookings.add(booking);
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

  Future<void> updateBookingStatus(String bookingId, String status) async {
    try {
      await _bookingRepository.updateBookingStatus(bookingId, status);
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
}
