import 'package:flutter/material.dart';

class DetailsFavoriteButton extends StatelessWidget {
  const DetailsFavoriteButton({
    required this.isFavorite,
    required this.onPressed,
    super.key,
  });

  final bool isFavorite;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(
          isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
        ),
        label: Text(isFavorite ? 'В обраному' : 'Додати в обране'),
      ),
    );
  }
}
