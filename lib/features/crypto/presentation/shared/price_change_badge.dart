import 'package:flutter/material.dart';

import '../../../../core/utils/market_formatters.dart';

class PriceChangeBadge extends StatelessWidget {
  const PriceChangeBadge({required this.value, super.key});

  final double? value;

  @override
  Widget build(BuildContext context) {
    final isPositive = (value ?? 0) >= 0;
    final color = value == null
        ? Colors.blueGrey
        : isPositive
        ? const Color(0xFF0E7A4F)
        : const Color(0xFFB3261E);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        child: Text(
          MarketFormatters.percent(value),
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
