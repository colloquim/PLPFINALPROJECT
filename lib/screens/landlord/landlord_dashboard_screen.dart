// screens/landlord/landlord_dashboard_screen.dart
import 'package:flutter/material.dart';
import '../../routes/app_routes.dart';
import '../../widgets/custom_button.dart';
import '../../services/database_service.dart';

class LandlordDashboardScreen extends StatefulWidget {
  const LandlordDashboardScreen({Key? key}) : super(key: key);

  @override
  State<LandlordDashboardScreen> createState() =>
      _LandlordDashboardScreenState();
}

class _LandlordDashboardScreenState extends State<LandlordDashboardScreen> {
  int _totalListings = 0;
  int _pendingRequests = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  void _loadDashboardData() async {
    // Replace with your API/Firebase calls
    final totalListings = await DatabaseService.getTotalListings();
    final pendingRequests = await DatabaseService.getPendingBookingRequests();

    setState(() {
      _totalListings = totalListings;
      _pendingRequests = pendingRequests;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Landlord Dashboard'),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Summary Cards
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildSummaryCard('Total Listings', _totalListings),
                      _buildSummaryCard('Pending Requests', _pendingRequests),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Quick Action Buttons
                  CustomButton(
                    text: 'Add Listing',
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.addListing),
                  ),
                  const SizedBox(height: 16),
                  CustomButton(
                    text: 'My Listings',
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.myListings),
                  ),
                  const SizedBox(height: 16),
                  CustomButton(
                    text: 'Booking Requests',
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.bookingRequests),
                  ),
                  const SizedBox(height: 16),
                  CustomButton(
                    text: 'Profile',
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.landlordProfile),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSummaryCard(String title, int value) {
    return Card(
      elevation: 2,
      child: Container(
        padding: const EdgeInsets.all(16),
        width: 150,
        height: 100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
              value.toString(),
              style: const TextStyle(fontSize: 24, color: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
}
