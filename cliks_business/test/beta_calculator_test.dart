import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clicks_business_frontend/widgets/calculator/beta_calculator.dart';

void main() {
  testWidgets('BetaCalculator hides TAPE ARCHIVES history initially and toggles on tap', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              padding: EdgeInsets.all(12),
              child: BetaCalculator(),
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // History section should be collapsed/hidden initially
    expect(find.text('TAPE ARCHIVES'), findsNothing);
    expect(find.text('# BETA CALC'), findsOneWidget);
    expect(find.text('Set a base value to begin tape log'), findsOneWidget);
    expect(find.text('RUNNING TOTAL'), findsOneWidget);

    // Tapping History icon reveals TAPE ARCHIVES
    await tester.tap(find.byTooltip('History'));
    await tester.pumpAndSettle();
    expect(find.text('TAPE ARCHIVES'), findsOneWidget);

    // Tapping History icon again hides TAPE ARCHIVES
    await tester.tap(find.byTooltip('History'));
    await tester.pumpAndSettle();
    expect(find.text('TAPE ARCHIVES'), findsNothing);
  });
}
