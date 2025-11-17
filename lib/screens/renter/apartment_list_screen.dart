// screens/renter/apartment_list_screen.dart
import 'package:flutter/material.dart';
import '../../models/apartment.dart';
import '../../services/database_service.dart';
import '../../widgets/apartment_card.dart';
import 'apartment_detail_screen.dart';

class ApartmentListScreen extends StatefulWidget {
  const ApartmentListScreen({Key? key}) : super(key: key);

  @override
  State<ApartmentListScreen> createState() => _ApartmentListScreenState();
}

class _ApartmentListScreenState extends State<ApartmentListScreen> {
  bool _isLoading = true;
  List<Apartment> _apartments = [];

  @override
  void initState() {
    super.initState();
    _loadApartments();
  }

  void _loadApartments() async {
    final listings = await DatabaseService.getAllApartments();
    setState(() {
      _apartments = listings;
      _isLoading = false;
    });
  }

  void _goToDetail(Apartment apartment) {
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
      appBar: AppBar(title: const Text('Apartments')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _apartments.isEmpty
          ? const Center(child: Text('No apartments available.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _apartments.length,
              itemBuilder: (context, index) {
                final apartment = _apartments[index];
                return GestureDetector(
                  onTap: () => _goToDetail(apartment),
                  child: ApartmentCard(apartment: apartment),
                );
              },
            ),
    );
  }
}
