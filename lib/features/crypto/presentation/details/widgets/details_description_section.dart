import 'package:flutter/material.dart';

class DetailsDescriptionSection extends StatelessWidget {
  const DetailsDescriptionSection({
    required this.description,
    required this.isLoading,
    super.key,
  });

  final String? description;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final visibleDescription = _visibleDescription;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE4E8EB)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Опис',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                if (isLoading)
                  const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              visibleDescription,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                height: 1.45,
                color: Colors.blueGrey.shade800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String get _visibleDescription {
    final value = description?.trim();
    if (value == null ||
        value.isEmpty ||
        value.startsWith('Seeded market snapshot')) {
      return 'Опис поки недоступний. Додаток показує кешовані ринкові дані й оновить цей блок, коли CoinGecko поверне деталі.';
    }

    return value;
  }
}
