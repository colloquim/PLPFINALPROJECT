// screens/renter/favorites_screen.dart
import 'package:flutter/material.dart';
import '../../models/apartment.dart';
import '../../services/database_service.dart';
import '../../widgets/apartment_card.dart';
import 'apartment_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  bool _isLoading = true;
  List<Apartment> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  void _loadFavorites() async {
    // For MVP, replace with logged-in user ID
    final favorites = await DatabaseService.getMyFavorites(
      renterId: 'renter123',
    );
    setState(() {
      _favorites = favorites;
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

  void _removeFavorite(String apartmentId) async {
    await DatabaseService.removeFavorite(apartmentId, renterId: 'renter123');
    _loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _favorites.isEmpty
          ? const Center(child: Text('No favorites yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _favorites.length,
              itemBuilder: (context, index) {
                final apartment = _favorites[index];
                return Dismissible(
                  key: Key(apartment.id),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => _removeFavorite(apartment.id),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 16),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  child: GestureDetector(
                    onTap: () => _goToDetail(apartment),
                    child: ApartmentCard(apartment: apartment),
                  ),
                );
              },
            ),
    );
  }
}
