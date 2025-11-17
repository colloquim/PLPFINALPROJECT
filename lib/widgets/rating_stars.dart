// widgets/rating_stars.dart
import 'package:flutter/material.dart';

class RatingStars extends StatelessWidget {
  final int rating; // current rating (0–5)
  final double iconSize;
  final Function(int)?
  onRatingChanged; // optional callback for interactive stars

  const RatingStars({
    Key? key,
    required this.rating,
    this.iconSize = 20,
    this.onRatingChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return IconButton(
          padding: EdgeInsets.zero,
          constraints: BoxConstraints(),
          icon: Icon(
            index < rating ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: iconSize,
          ),
          onPressed: onRatingChanged != null
              ? () => onRatingChanged!(index + 1)
              : null,
        );
      }),
    );
  }
}
