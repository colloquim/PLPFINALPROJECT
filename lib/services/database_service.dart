// services/database_service.dart
import '../models/apartment.dart';
import '../models/booking.dart';
import '../models/review.dart';
import '../models/user.dart';

class DatabaseService {
  // --- Apartments ---
  static Future<List<Apartment>> getAllApartments() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      Apartment(
        id: 'apt1',
        title: 'Luxury 2 Bedroom',
        location: 'Westlands, Nairobi',
        price: 25000,
        bedrooms: 2,
        bathrooms: 1,
        images: ['https://via.placeholder.com/400'],
        rating: 4,
      ),
      Apartment(
        id: 'apt2',
        title: 'Cozy 1 Bedroom',
        location: 'Kilimani, Nairobi',
        price: 18000,
        bedrooms: 1,
        bathrooms: 1,
        images: ['https://via.placeholder.com/400'],
        rating: 5,
      ),
    ];
  }

  static Future<Apartment> getApartmentById(String id) async {
    final all = await getAllApartments();
    return all.firstWhere((apt) => apt.id == id);
  }

  // --- Bookings ---
  static Future<List<Booking>> getMyBookings({required String renterId}) async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      Booking(
        id: 'b1',
        apartmentId: 'apt1',
        apartmentTitle: 'Luxury 2 Bedroom',
        renterId: renterId,
        status: 'Approved',
        startDate: '2025-12-01',
        endDate: '2025-12-05',
      ),
    ];
  }

  // --- Reviews ---
  static Future<Map<String, dynamic>> submitReview(Review review) async {
    await Future.delayed(const Duration(seconds: 1));
    return {'success': true, 'message': 'Review submitted successfully'};
  }

  // --- Users ---
  static Future<User> getUserById(String userId) async {
    await Future.delayed(const Duration(seconds: 1));
    return User(
      id: userId,
      name: 'John Doe',
      email: 'john@example.com',
      phone: '+254712345678',
      role: 'renter',
    );
  }
}
