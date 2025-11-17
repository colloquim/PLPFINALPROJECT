// screens/landlord/add_listing_screen.dart
import 'package:flutter/material.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../services/database_service.dart';

class AddListingScreen extends StatefulWidget {
  const AddListingScreen({Key? key}) : super(key: key);

  @override
  State<AddListingScreen> createState() => _AddListingScreenState();
}

class _AddListingScreenState extends State<AddListingScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _bedroomsController = TextEditingController();
  final TextEditingController _bathroomsController = TextEditingController();

  bool _isLoading = false;

  void _submitListing() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final result = await DatabaseService.addListing(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        price: double.tryParse(_priceController.text.trim()) ?? 0.0,
        location: _locationController.text.trim(),
        bedrooms: int.tryParse(_bedroomsController.text.trim()) ?? 0,
        bathrooms: int.tryParse(_bathroomsController.text.trim()) ?? 0,
        images: [], // For MVP, you can integrate image picker later
      );

      setState(() => _isLoading = false);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(result.message)));

      if (result.success) {
        Navigator.pop(context); // Go back to landlord dashboard or listings
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Listing')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextField(
                controller: _titleController,
                labelText: 'Title',
                validator: (value) => value!.isEmpty ? 'Enter a title' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _descriptionController,
                labelText: 'Description',
                maxLines: 3,
                validator: (value) =>
                    value!.isEmpty ? 'Enter a description' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _priceController,
                labelText: 'Price',
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'Enter a price' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _locationController,
                labelText: 'Location',
                validator: (value) => value!.isEmpty ? 'Enter location' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _bedroomsController,
                labelText: 'Bedrooms',
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'Enter number of bedrooms' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _bathroomsController,
                labelText: 'Bathrooms',
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'Enter number of bathrooms' : null,
              ),
              const SizedBox(height: 32),
              CustomButton(
                text: _isLoading ? 'Adding...' : 'Add Listing',
                onPressed: _isLoading ? null : _submitListing,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
