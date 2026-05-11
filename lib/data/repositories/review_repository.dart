import '../models/review_model.dart';
import '../sources/firestore_service.dart';

class ReviewRepository {
  final FirestoreService _firestoreService;

  ReviewRepository(this._firestoreService);

  /// Get all reviews for a specific house
  Stream<List<ReviewModel>> getHouseReviews(String houseId) {
    return _firestoreService.collectionStream(
      path: 'reviews',
      builder: (data, id) => ReviewModel.fromMap(data, id),
      queryBuilder: (query) => query
          .where('houseId', isEqualTo: houseId)
          .orderBy('timestamp', descending: true),
    );
  }

  /// Add a new review
  Future<void> addReview(ReviewModel review) async {
    await _firestoreService.setData(
      path: 'reviews/${review.id.isEmpty ? DateTime.now().millisecondsSinceEpoch : review.id}',
      data: review.toMap(),
    );
    
    // In a real app, you would also update the average rating in the House document here.
  }
}
