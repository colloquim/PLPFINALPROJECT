// screens/renter/write_review_screen.dart
import 'package:flutter/material.dart';
import '../../models/review.dart';
import '../../services/database_service.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/rating_stars.dart';

class WriteReviewScreen extends StatefulWidget {
  final String apartmentId;
  final String apartmentTitle;

  const WriteReviewScreen({
    Key? key,
    required this.apartmentId,
    required this.apartmentTitle,
  }) : super(key: key);

  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen> {
  final TextEditingController _reviewController = TextEditingController();
  int _rating = 5;
  bool _isSubmitting = false;

  void _submitReview() async {
    if (_reviewController.text.isEmpty) return;

    setState(() {
      _isSubmitting = true;
    });

    final review = Review(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      apartmentId: widget.apartmentId,
      apartmentTitle: widget.apartmentTitle,
      renterId: 'renter123', // Replace with logged-in user ID
      renterName: 'John Doe', // Replace with logged-in user name
      rating: _rating,
      comment: _reviewController.text,
      date: DateTime.now(),
    );

    final result = await DatabaseService.submitReview(review);

    setState(() {
      _isSubmitting = false;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(result['message'])));

    if (result['success']) {
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Review: ${widget.apartmentTitle}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Rating', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            RatingStars(
              rating: _rating,
              onRatingChanged: (value) => setState(() => _rating = value),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _reviewController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Write your review here...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            _isSubmitting
                ? const CircularProgressIndicator()
                : CustomButton(text: 'Submit Review', onPressed: _submitReview),
          ],
        ),
      ),
    );
  }
}
