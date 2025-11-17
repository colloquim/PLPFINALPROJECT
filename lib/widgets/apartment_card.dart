// widgets/apartment_card.dart
import 'package:flutter/material.dart';
import '../models/apartment.dart';
import '../utils/helpers.dart';
import 'image_carousel.dart';
import 'rating_stars.dart';

class ApartmentCard extends StatelessWidget {
  final Apartment apartment;
  final VoidCallback? onTap;

  const ApartmentCard({Key? key, required this.apartment, this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageCarousel(images: apartment.images),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    apartment.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    apartment.location,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        Helpers.formatCurrency(apartment.price.toDouble()),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.bed, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text('${apartment.bedrooms}'),
                          const SizedBox(width: 12),
                          Icon(
                            Icons.bathtub,
                            size: 16,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(width: 4),
                          Text('${apartment.bathrooms}'),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  RatingStars(rating: apartment.rating ?? 0),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
