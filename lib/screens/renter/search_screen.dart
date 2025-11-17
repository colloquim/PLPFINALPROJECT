// screens/renter/search_screen.dart
import 'package:flutter/material.dart';
import '../../models/apartment.dart';
import '../../services/database_service.dart';
import '../../widgets/apartment_card.dart';
import 'apartment_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController _searchController = TextEditingController();
  bool _isLoading = false;
  List<Apartment> _results = [];

  void _performSearch(String query) async {
    setState(() {
      _isLoading = true;
    });

    // For MVP, search within mock data
    final allApartments = await DatabaseService.getAllApartments();
    final filtered = allApartments
        .where(
          (apt) =>
              apt.title.toLowerCase().contains(query.toLowerCase()) ||
              apt.location.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    setState(() {
      _results = filtered;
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
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Apartments')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by title or location',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => _performSearch(_searchController.text),
                ),
                border: const OutlineInputBorder(),
              ),
              onSubmitted: _performSearch,
            ),
            const SizedBox(height: 16),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _results.isEmpty
                ? const Expanded(
                    child: Center(child: Text('No results found.')),
                  )
                : Expanded(
                    child: ListView.builder(
                      itemCount: _results.length,
                      itemBuilder: (context, index) {
                        final apartment = _results[index];
                        return GestureDetector(
                          onTap: () => _goToDetail(apartment),
                          child: ApartmentCard(apartment: apartment),
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
