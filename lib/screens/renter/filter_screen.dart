// screens/renter/filter_screen.dart
import 'package:flutter/material.dart';
import '../../widgets/custom_button.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({Key? key}) : super(key: key);

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  double _minPrice = 0;
  double _maxPrice = 5000;
  int _bedrooms = 1;
  int _bathrooms = 1;
  String _selectedLocation = 'Nairobi';

  final List<String> _locations = ['Nairobi', 'Mombasa', 'Kisumu', 'Eldoret'];

  void _applyFilters() {
    final filters = {
      'minPrice': _minPrice,
      'maxPrice': _maxPrice,
      'bedrooms': _bedrooms,
      'bathrooms': _bathrooms,
      'location': _selectedLocation,
    };
    Navigator.pop(context, filters); // Return filters to previous screen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Filter Apartments')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Price Range', style: TextStyle(fontSize: 16)),
            RangeSlider(
              values: RangeValues(_minPrice, _maxPrice),
              min: 0,
              max: 5000,
              divisions: 50,
              labels: RangeLabels(
                '\$${_minPrice.toInt()}',
                '\$${_maxPrice.toInt()}',
              ),
              onChanged: (values) {
                setState(() {
                  _minPrice = values.start;
                  _maxPrice = values.end;
                });
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('Bedrooms: '),
                DropdownButton<int>(
                  value: _bedrooms,
                  items: List.generate(5, (index) => index + 1)
                      .map((e) => DropdownMenuItem(value: e, child: Text('$e')))
                      .toList(),
                  onChanged: (value) => setState(() => _bedrooms = value ?? 1),
                ),
                const SizedBox(width: 16),
                const Text('Bathrooms: '),
                DropdownButton<int>(
                  value: _bathrooms,
                  items: List.generate(5, (index) => index + 1)
                      .map((e) => DropdownMenuItem(value: e, child: Text('$e')))
                      .toList(),
                  onChanged: (value) => setState(() => _bathrooms = value ?? 1),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('Location: '),
                DropdownButton<String>(
                  value: _selectedLocation,
                  items: _locations
                      .map(
                        (loc) => DropdownMenuItem(value: loc, child: Text(loc)),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setState(() => _selectedLocation = value ?? 'Nairobi'),
                ),
              ],
            ),
            const Spacer(),
            CustomButton(text: 'Apply Filters', onPressed: _applyFilters),
          ],
        ),
      ),
    );
  }
}
