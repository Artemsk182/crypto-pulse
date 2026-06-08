import 'package:crypto_tracker/features/crypto/presentation/list/widgets/crypto_search_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CryptoSearchField exposes and clears the search query', (
    tester,
  ) async {
    String latestQuery = '';

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CryptoSearchField(
            value: '',
            onChanged: (value) => latestQuery = value,
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.close_rounded), findsNothing);

    await tester.enterText(find.byType(TextField), 'btc');
    await tester.pump();

    expect(latestQuery, 'btc');
    expect(find.byIcon(Icons.close_rounded), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pump();

    expect(latestQuery, '');
    expect(find.byIcon(Icons.close_rounded), findsNothing);
  });
}
