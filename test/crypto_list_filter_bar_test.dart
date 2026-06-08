import 'package:crypto_tracker/features/crypto/presentation/list/crypto_list_view_model.dart';
import 'package:crypto_tracker/features/crypto/presentation/list/widgets/crypto_list_filter_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CryptoListFilterBar switches to favorites', (tester) async {
    CryptoListFilter selectedFilter = CryptoListFilter.all;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CryptoListFilterBar(
            filter: selectedFilter,
            onChanged: (value) => selectedFilter = value,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Обране'));
    await tester.pump();

    expect(selectedFilter, CryptoListFilter.favorites);
  });
}
