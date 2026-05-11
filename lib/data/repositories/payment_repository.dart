import '../models/payment_model.dart';
import '../sources/firestore_service.dart';

class PaymentRepository {
  final FirestoreService _firestoreService;

  PaymentRepository(this._firestoreService);

  Future<void> processPayment(PaymentModel payment) async {
    await _firestoreService.setData(
      path: 'payments/${payment.id}',
      data: payment.toMap(),
    );
  }

  Stream<List<PaymentModel>> getRenterPayments(String renterId) {
    return _firestoreService.collectionStream(
      path: 'payments',
      builder: (data, id) => PaymentModel.fromMap(data, id),
      queryBuilder: (query) => query.where('renterId', isEqualTo: renterId),
    );
  }
}
