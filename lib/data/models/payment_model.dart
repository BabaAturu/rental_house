class PaymentModel {
  final String id;
  final String bookingId;
  final String renterId;
  final double amount;
  final DateTime paymentDate;
  final String paymentMethod;
  final String status; // 'pending', 'completed', 'failed'

  PaymentModel({
    required this.id,
    required this.bookingId,
    required this.renterId,
    required this.amount,
    required this.paymentDate,
    required this.paymentMethod,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bookingId': bookingId,
      'renterId': renterId,
      'amount': amount,
      'paymentDate': paymentDate.toIso8601String(),
      'paymentMethod': paymentMethod,
      'status': status,
    };
  }

  factory PaymentModel.fromMap(Map<String, dynamic> map, String id) {
    return PaymentModel(
      id: id,
      bookingId: map['bookingId'] ?? '',
      renterId: map['renterId'] ?? '',
      amount: (map['amount'] ?? 0.0).toDouble(),
      paymentDate: DateTime.parse(map['paymentDate']),
      paymentMethod: map['paymentMethod'] ?? '',
      status: map['status'] ?? 'pending',
    );
  }
}
