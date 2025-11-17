// screens/models/apartment.dart
class Apartment {
  final String id;
  final String title;
  final String description;
  final double price;
  final String location;
  final int bedrooms;
  final int bathrooms;
  final List<String> images; // URLs or local paths
  final String landlordId; // optional, useful for linking listings to landlords

  Apartment({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.location,
    required this.bedrooms,
    required this.bathrooms,
    required this.images,
    this.landlordId = '',
  });

  // Convert Apartment object to Map (for database/API)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'location': location,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'images': images,
      'landlordId': landlordId,
    };
  }

  // Create Apartment object from Map (from database/API)
  factory Apartment.fromMap(Map<String, dynamic> map) {
    return Apartment(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] is int)
          ? (map['price'] as int).toDouble()
          : (map['price'] ?? 0.0),
      location: map['location'] ?? '',
      bedrooms: map['bedrooms'] ?? 0,
      bathrooms: map['bathrooms'] ?? 0,
      images: List<String>.from(map['images'] ?? []),
      landlordId: map['landlordId'] ?? '',
    );
  }
}
