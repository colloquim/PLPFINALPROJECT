// screens/models/review.dart
class Review {
  final String id;
  final String apartmentId;
  final String renterId;
  final String renterName; // optional, for display
  final String comment;
  final double rating; // e.g., 1.0 to 5.0
  final String date; // store as String for MVP

  Review({
    required this.id,
    required this.apartmentId,
    required this.renterId,
    required this.renterName,
    required this.comment,
    required this.rating,
    required this.date,
  });

  // Convert Review object to Map (for database/API)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'apartmentId': apartmentId,
      'renterId': renterId,
      'renterName': renterName,
      'comment': comment,
      'rating': rating,
      'date': date,
    };
  }

  // Create Review object from Map (from database/API)
  factory Review.fromMap(Map<String, dynamic> map) {
    return Review(
      id: map['id'] ?? '',
      apartmentId: map['apartmentId'] ?? '',
      renterId: map['renterId'] ?? '',
      renterName: map['renterName'] ?? '',
      comment: map['comment'] ?? '',
      rating: (map['rating'] is int)
          ? (map['rating'] as int).toDouble()
          : (map['rating'] ?? 0.0),
      date: map['date'] ?? '',
    );
  }
}
