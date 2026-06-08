import 'package:flutter/material.dart';

import '../crypto_list_view_model.dart';

class CryptoListFilterBar extends StatelessWidget {
  const CryptoListFilterBar({
    required this.filter,
    required this.onChanged,
    super.key,
  });

  final CryptoListFilter filter;
  final ValueChanged<CryptoListFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: SizedBox(
        width: double.infinity,
        child: SegmentedButton<CryptoListFilter>(
          segments: const [
            ButtonSegment(
              value: CryptoListFilter.all,
              icon: Icon(Icons.format_list_bulleted_rounded),
              label: Text('Усі'),
            ),
            ButtonSegment(
              value: CryptoListFilter.favorites,
              icon: Icon(Icons.star_rounded),
              label: Text('Обране'),
            ),
          ],
          selected: {filter},
          showSelectedIcon: false,
          onSelectionChanged: (selection) => onChanged(selection.first),
        ),
      ),
    );
  }
}
