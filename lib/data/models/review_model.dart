import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {
  final String id;
  final String houseId;
  final String userId;
  final String userName;
  final String? userProfilePic;
  final String comment;
  final double rating;
  final DateTime timestamp;

  ReviewModel({
    required this.id,
    required this.houseId,
    required this.userId,
    required this.userName,
    this.userProfilePic,
    required this.comment,
    required this.rating,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'houseId': houseId,
      'userId': userId,
      'userName': userName,
      'userProfilePic': userProfilePic,
      'comment': comment,
      'rating': rating,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }

  factory ReviewModel.fromMap(Map<String, dynamic> map, String id) {
    return ReviewModel(
      id: id,
      houseId: map['houseId'] ?? '',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? 'Anonymous',
      userProfilePic: map['userProfilePic'],
      comment: map['comment'] ?? '',
      rating: (map['rating'] ?? 0.0).toDouble(),
      timestamp: (map['timestamp'] as Timestamp).toDate(),
    );
  }
}
