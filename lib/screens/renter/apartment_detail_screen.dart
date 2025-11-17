// screens/renter/apartment_detail_screen.dart
import 'package:flutter/material.dart';
import '../../models/apartment.dart';
import '../../services/database_service.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/image_carousel.dart';

class ApartmentDetailScreen extends StatelessWidget {
  final Apartment apartment;

  const ApartmentDetailScreen({Key? key, required this.apartment})
    : super(key: key);

  void _bookApartment(BuildContext context) async {
    // Replace with real user ID in your app
    const String renterId = 'renter123';
    const String renterName = 'John Doe';

    final result = await DatabaseService.createBooking(
      apartmentId: apartment.id,
      apartmentTitle: apartment.title,
      renterId: renterId,
      renterName: renterName,
      startDate: '2025-12-20', // replace with selected date
      endDate: '2025-12-25', // replace with selected date
    );

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(result['message'])));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(apartment.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Images
          ImageCarousel(images: apartment.images),

          const SizedBox(height: 16),
          Text(
            apartment.title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('Location: ${apartment.location}'),
          Text('Price: \$${apartment.price.toStringAsFixed(2)}'),
          Text(
            'Bedrooms: ${apartment.bedrooms}, Bathrooms: ${apartment.bathrooms}',
          ),

          const SizedBox(height: 16),
          Text(apartment.description, style: const TextStyle(fontSize: 16)),

          const SizedBox(height: 32),
          CustomButton(
            text: 'Book Now',
            onPressed: () => _bookApartment(context),
          ),
        ],
      ),
    );
  }
}
