import 'package:intl/intl.dart';

class MarketFormatters {
  const MarketFormatters._();

  static String usd(num value) {
    final decimalDigits = value.abs() < 1
        ? 6
        : value.abs() < 100
        ? 2
        : 0;

    return NumberFormat.currency(
      symbol: r'$',
      decimalDigits: decimalDigits,
    ).format(value);
  }

  static String compactUsd(num value) {
    return NumberFormat.compactCurrency(
      symbol: r'$',
      decimalDigits: 2,
    ).format(value);
  }

  static String percent(num? value) {
    if (value == null) {
      return 'N/A';
    }

    final sign = value > 0 ? '+' : '';
    return '$sign${value.toStringAsFixed(2)}%';
  }

  static String updatedAt(DateTime value) {
    return DateFormat('dd MMM, HH:mm').format(value.toLocal());
  }
}
