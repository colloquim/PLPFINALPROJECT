// screens/renter/home_screen.dart
import 'package:flutter/material.dart';
import '../../models/apartment.dart';
import '../../services/database_service.dart';
import '../../widgets/apartment_card.dart';
import 'apartment_list_screen.dart';
import 'favorites_screen.dart';
import 'map_view_screen.dart';
import 'filter_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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

  void _goToSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ApartmentListScreen()),
    );
  }

  void _goToFavorites() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FavoritesScreen()),
    );
  }

  void _goToMapView() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MapViewScreen()),
    );
  }

  void _goToFilter() async {
    final filters = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FilterScreen()),
    );
    // Apply filters to apartment list if returned
    if (filters != null && filters is Map) {
      setState(() {
        _apartments = _apartments.where((apt) {
          final minPrice = filters['minPrice'] ?? 0;
          final maxPrice = filters['maxPrice'] ?? double.infinity;
          final bedrooms = filters['bedrooms'] ?? 1;
          final bathrooms = filters['bathrooms'] ?? 1;
          final location = filters['location'] ?? '';

          return apt.price >= minPrice &&
              apt.price <= maxPrice &&
              apt.bedrooms >= bedrooms &&
              apt.bathrooms >= bathrooms &&
              apt.location == location;
        }).toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: _goToFavorites,
          ),
          IconButton(icon: const Icon(Icons.map), onPressed: _goToMapView),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _goToFilter,
          ),
        ],
      ),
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
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ApartmentDetailScreen(apartment: apartment),
                      ),
                    );
                  },
                  child: ApartmentCard(apartment: apartment),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToSearch,
        child: const Icon(Icons.search),
      ),
    );
  }
}
