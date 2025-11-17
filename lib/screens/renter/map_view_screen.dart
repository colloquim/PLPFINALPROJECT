// screens/renter/map_view_screen.dart
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../models/apartment.dart';
import '../../services/database_service.dart';
import 'apartment_detail_screen.dart';

class MapViewScreen extends StatefulWidget {
  const MapViewScreen({Key? key}) : super(key: key);

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

class _MapViewScreenState extends State<MapViewScreen> {
  final Set<Marker> _markers = {};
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
      _markers.addAll(
        listings.map(
          (apt) => Marker(
            markerId: MarkerId(apt.id),
            position: LatLng(
              1.2921 + _randomOffset(apt.id), // mock latitude
              36.8219 + _randomOffset(apt.id), // mock longitude
            ),
            infoWindow: InfoWindow(
              title: apt.title,
              snippet: '\$${apt.price.toStringAsFixed(2)}',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ApartmentDetailScreen(apartment: apt),
                  ),
                );
              },
            ),
          ),
        ),
      );
      _isLoading = false;
    });
  }

  double _randomOffset(String id) {
    // Simple way to differentiate markers
    return (id.codeUnitAt(0) % 10) * 0.001;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Map View')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: LatLng(1.2921, 36.8219), // Nairobi center
                zoom: 12,
              ),
              markers: _markers,
            ),
    );
  }
}
