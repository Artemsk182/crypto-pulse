import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CoinAvatar extends StatelessWidget {
  const CoinAvatar({
    required this.imageUrl,
    required this.symbol,
    this.size = 44,
    super.key,
  });

  final String imageUrl;
  final String symbol;
  final double size;

  @override
  Widget build(BuildContext context) {
    final fallback = CircleAvatar(
      radius: size / 2,
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      child: Text(
        symbol.characters.take(2).toString(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: Theme.of(context).colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );

    if (imageUrl.isEmpty) {
      return fallback;
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      imageBuilder: (_, imageProvider) => CircleAvatar(
        radius: size / 2,
        backgroundImage: imageProvider,
        backgroundColor: Colors.white,
      ),
      placeholder: (_, _) => SizedBox.square(
        dimension: size,
        child: const CircularProgressIndicator(strokeWidth: 2),
      ),
      errorWidget: (_, _, _) => fallback,
      fadeInDuration: const Duration(milliseconds: 180),
      memCacheHeight: (size * 2).round(),
      memCacheWidth: (size * 2).round(),
    );
  }
}
