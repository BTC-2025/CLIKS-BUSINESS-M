import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clicks_business_frontend/features/dashboard/dashboard_page.dart';
import 'package:clicks_business_frontend/features/billing/pages/accounting_page.dart';

void main() {
  testWidgets('DashboardPage renders timeframes and Calendar range without overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(body: DashboardPage()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Business Overview'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('This Month'), findsOneWidget);
    expect(find.text('FY 2026-27'), findsAtLeastNWidgets(1));
    expect(find.text('All Time'), findsOneWidget);
    expect(find.text('Calendar'), findsOneWidget);
    expect(find.text('Customise Dashboard'), findsOneWidget);
    expect(find.text('Sales By Timeframe:'), findsOneWidget);

    // Switch to Calendar timeframe
    await tester.tap(find.text('Calendar'));
    await tester.pumpAndSettle();
    expect(find.text('From:'), findsOneWidget);
    expect(find.text('To:'), findsOneWidget);

    // Also verify mobile viewport (360px) renders without overflow
    await tester.binding.setSurfaceSize(const Size(360, 800));
    await tester.pumpAndSettle();
  });

  testWidgets('AccountingPage Receivables & Payables and Customer Outstanding Profiles render without overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(body: AccountingPage()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Navigate to Receivables & Payables tab
    await tester.tap(find.text('Receivables & Payables'));
    await tester.pumpAndSettle();

    expect(find.text('Aging Report (Receivables)'), findsOneWidget);
    expect(find.text('Party-wise Outstanding'), findsOneWidget);
    expect(find.text('VIEW ALL PARTY'), findsOneWidget);

    // Open Customer Outstanding Profiles view
    await tester.tap(find.text('VIEW ALL PARTY'));
    await tester.pumpAndSettle();
    expect(find.text('Customer Outstanding Profiles'), findsOneWidget);
    expect(find.text('Back to Dashboard'), findsOneWidget);

    // Return to dashboard view
    await tester.tap(find.text('Back to Dashboard'));
    await tester.pumpAndSettle();
    expect(find.text('Party-wise Outstanding'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
