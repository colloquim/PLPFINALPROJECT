// screens/landlord/booking_requests_screen.dart
import 'package:flutter/material.dart';
import '../../services/database_service.dart';
import '../../models/booking.dart';
import '../../widgets/custom_button.dart';

class BookingRequestsScreen extends StatefulWidget {
  const BookingRequestsScreen({Key? key}) : super(key: key);

  @override
  State<BookingRequestsScreen> createState() => _BookingRequestsScreenState();
}

class _BookingRequestsScreenState extends State<BookingRequestsScreen> {
  bool _isLoading = true;
  List<Booking> _requests = [];

  @override
  void initState() {
    super.initState();
    _loadBookingRequests();
  }

  void _loadBookingRequests() async {
    final bookings = await DatabaseService.getBookingRequests();
    setState(() {
      _requests = bookings;
      _isLoading = false;
    });
  }

  void _updateRequestStatus(Booking booking, String status) async {
    setState(() => _isLoading = true);
    final result = await DatabaseService.updateBookingStatus(
      booking.id,
      status,
    );

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(result.message)));

    if (result.success) {
      _loadBookingRequests();
    } else {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Requests')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _requests.isEmpty
          ? const Center(child: Text('No booking requests yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _requests.length,
              itemBuilder: (context, index) {
                final booking = _requests[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking.apartmentTitle,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text('Renter: ${booking.renterName}'),
                        Text(
                          'Dates: ${booking.startDate} - ${booking.endDate}',
                        ),
                        Text('Status: ${booking.status}'),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: CustomButton(
                                text: 'Approve',
                                onPressed: booking.status == 'Pending'
                                    ? () => _updateRequestStatus(
                                        booking,
                                        'Approved',
                                      )
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: CustomButton(
                                text: 'Decline',
                                onPressed: booking.status == 'Pending'
                                    ? () => _updateRequestStatus(
                                        booking,
                                        'Declined',
                                      )
                                    : null,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
