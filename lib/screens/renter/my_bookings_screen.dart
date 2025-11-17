// screens/renter/my_bookings_screen.dart
import 'package:flutter/material.dart';
import '../../models/booking.dart';
import '../../services/database_service.dart';
import 'apartment_detail_screen.dart';
import '../../models/apartment.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({Key? key}) : super(key: key);

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  bool _isLoading = true;
  List<Booking> _bookings = [];

  @override
  void initState() {
    super.initState();
    _loadBookings();
  }

  void _loadBookings() async {
    // Replace with actual logged-in user ID
    final bookings = await DatabaseService.getMyBookings(renterId: 'renter123');
    setState(() {
      _bookings = bookings;
      _isLoading = false;
    });
  }

  void _goToApartmentDetail(String apartmentId) async {
    final apartment = await DatabaseService.getApartmentById(apartmentId);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ApartmentDetailScreen(apartment: apartment),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _bookings.isEmpty
          ? const Center(child: Text('No bookings yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _bookings.length,
              itemBuilder: (context, index) {
                final booking = _bookings[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ListTile(
                    title: Text(booking.apartmentTitle),
                    subtitle: Text(
                      'From: ${booking.startDate} To: ${booking.endDate}',
                    ),
                    trailing: Text(
                      booking.status,
                      style: TextStyle(
                        color: booking.status == 'Approved'
                            ? Colors.green
                            : booking.status == 'Declined'
                            ? Colors.red
                            : Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onTap: () => _goToApartmentDetail(booking.apartmentId),
                  ),
                );
              },
            ),
    );
  }
}
