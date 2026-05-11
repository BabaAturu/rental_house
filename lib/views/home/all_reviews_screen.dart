import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/review_model.dart';

class AllReviewsScreen extends StatelessWidget {
  final List<ReviewModel> reviews;

  const AllReviewsScreen({super.key, required this.reviews});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${reviews.length} reviews"),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: reviews.length,
        separatorBuilder: (context, index) => const Divider(height: 32),
        itemBuilder: (context, index) {
          final review = reviews[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: review.userProfilePic != null 
                        ? NetworkImage(review.userProfilePic!) 
                        : null,
                    child: review.userProfilePic == null ? const Icon(Icons.person) : null,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(review.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                        DateFormat.yMMMM().format(review.timestamp),
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: List.generate(5, (i) => Icon(
                  Icons.star,
                  size: 14,
                  color: i < review.rating ? Colors.amber : Colors.grey[300],
                )),
              ),
              const SizedBox(height: 8),
              Text(
                review.comment,
                style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black87),
              ),
            ],
          );
        },
      ),
    );
  }
}
