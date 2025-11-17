// screens/landlord/edit_listing_screen.dart
import 'package:flutter/material.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../services/database_service.dart';
import '../../models/apartment.dart';

class EditListingScreen extends StatefulWidget {
  final Apartment apartment;

  const EditListingScreen({Key? key, required this.apartment})
    : super(key: key);

  @override
  State<EditListingScreen> createState() => _EditListingScreenState();
}

class _EditListingScreenState extends State<EditListingScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;
  late TextEditingController _locationController;
  late TextEditingController _bedroomsController;
  late TextEditingController _bathroomsController;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Initialize controllers with existing apartment data
    _titleController = TextEditingController(text: widget.apartment.title);
    _descriptionController = TextEditingController(
      text: widget.apartment.description,
    );
    _priceController = TextEditingController(
      text: widget.apartment.price.toString(),
    );
    _locationController = TextEditingController(
      text: widget.apartment.location,
    );
    _bedroomsController = TextEditingController(
      text: widget.apartment.bedrooms.toString(),
    );
    _bathroomsController = TextEditingController(
      text: widget.apartment.bathrooms.toString(),
    );
  }

  void _updateListing() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final result = await DatabaseService.updateListing(
        id: widget.apartment.id,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        price: double.tryParse(_priceController.text.trim()) ?? 0.0,
        location: _locationController.text.trim(),
        bedrooms: int.tryParse(_bedroomsController.text.trim()) ?? 0,
        bathrooms: int.tryParse(_bathroomsController.text.trim()) ?? 0,
        images: widget.apartment.images, // keep existing images for MVP
      );

      setState(() => _isLoading = false);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(result.message)));

      if (result.success) {
        Navigator.pop(context); // Go back to MyListingsScreen or dashboard
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Listing')),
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
                text: _isLoading ? 'Updating...' : 'Update Listing',
                onPressed: _isLoading ? null : _updateListing,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
