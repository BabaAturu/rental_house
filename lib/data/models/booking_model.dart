class BookingModel {
  final String id;
  final String houseId;
  final String renterId;
  final String ownerId;
  final DateTime checkInDate;
  final DateTime checkOutDate;
  final double totalPrice;
  final String status; // 'pending', 'confirmed', 'cancelled', 'completed'

  BookingModel({
    required this.id,
    required this.houseId,
    required this.renterId,
    required this.ownerId,
    required this.checkInDate,
    required this.checkOutDate,
    required this.totalPrice,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'houseId': houseId,
      'renterId': renterId,
      'ownerId': ownerId,
      'checkInDate': checkInDate.toIso8601String(),
      'checkOutDate': checkOutDate.toIso8601String(),
      'totalPrice': totalPrice,
      'status': status,
    };
  }

  factory BookingModel.fromMap(Map<String, dynamic> map, String id) {
    return BookingModel(
      id: id,
      houseId: map['houseId'] ?? '',
      renterId: map['renterId'] ?? '',
      ownerId: map['ownerId'] ?? '',
      checkInDate: DateTime.parse(map['checkInDate']),
      checkOutDate: DateTime.parse(map['checkOutDate']),
      totalPrice: (map['totalPrice'] ?? 0.0).toDouble(),
      status: map['status'] ?? 'pending',
    );
  }
}
