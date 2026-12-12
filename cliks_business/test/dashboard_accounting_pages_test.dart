import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:clicks_business_frontend/features/dashboard/dashboard_page.dart';
import 'package:clicks_business_frontend/features/billing/pages/accounting_page.dart';
import 'package:clicks_business_frontend/features/billing/pages/expenses_page.dart';
import 'package:clicks_business_frontend/features/billing/pages/fintech_page.dart';
import 'package:clicks_business_frontend/features/billing/pages/billing_page.dart';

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

    // Navigate to Expenses tab in Accounting
    await tester.tap(find.text('Expenses'));
    await tester.pumpAndSettle();
    expect(find.text('TOTAL MTD'), findsOneWidget);
    expect(find.text('OPERATING COSTS'), findsOneWidget);
    expect(find.text('TOP EXPENSE CAT.'), findsOneWidget);
    expect(find.text('PAYABLES BALANCE'), findsOneWidget);

    // Navigate to Cash & Bank tab in Accounting
    await tester.tap(find.text('Cash & Bank'));
    await tester.pumpAndSettle();
    expect(find.text('Accounts Overview'), findsOneWidget);
    expect(find.text('Show:'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ExpensesPage renders Registry & ITC and Recurring Subscriptions without overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(body: ExpensesPage()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Expenses & Operational Costs'), findsOneWidget);
    expect(find.text('Expenses Registry & ITC'), findsOneWidget);

    await tester.tap(find.text('Recurring Subscriptions'));
    await tester.pumpAndSettle();
    expect(find.text('Active Recurring bills & Subscriptions'), findsOneWidget);

    // Mobile viewport check
    await tester.binding.setSurfaceSize(const Size(360, 800));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('FintechPage renders Compliance Checklist and Accountant Connection without overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(body: FintechPage()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Revoke Access'), findsOneWidget);
    expect(find.text('Security Clearance & Shared Privileges:'), findsOneWidget);

    await tester.binding.setSurfaceSize(const Size(360, 800));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('BillingPage renders all 6 tabs including Sales Returns and e-Invoice without overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(body: BillingPage()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Orders List'), findsOneWidget);
    expect(find.text('Sales Returns (Customers)'), findsOneWidget);
    expect(find.text('Warranty & Replacement Claims'), findsOneWidget);
    expect(find.text('DELIVERY CHALLAN'), findsOneWidget);
    expect(find.text('e-Invoice'), findsOneWidget);
    expect(find.text('e-Way Bill'), findsOneWidget);

    await tester.tap(find.text('Sales Returns (Customers)'));
    await tester.pumpAndSettle();
    expect(find.text('Create Sales Return'), findsOneWidget);

    await tester.tap(find.text('e-Invoice'));
    await tester.pumpAndSettle();
    expect(find.text('Government Registered e-Invoices'), findsOneWidget);

    // Open Generate GST e-Invoice modal
    await tester.tap(find.text('Generate e-Invoice'));
    await tester.pumpAndSettle();
    expect(find.text('Generate GST e-Invoice'), findsOneWidget);
    expect(find.text('SENDER (FROM)'), findsOneWidget);
    expect(find.text('RECEIVER (TO)'), findsOneWidget);
    expect(find.text('TAX TYPE DETERMINED'), findsOneWidget);
    await tester.tap(find.byIcon(LucideIcons.x));
    await tester.pumpAndSettle();

    // Open Government e-Invoice Portal modal via QR icon on the first card (index 0 is the tab icon)
    await tester.tap(find.byIcon(LucideIcons.qrCode).at(1));
    await tester.pumpAndSettle();
    expect(find.text('Government e-Invoice Portal'), findsOneWidget);
    expect(find.text('GOVERNMENT INVOICE REFERENCE NUMBER (IRN)'), findsOneWidget);
    await tester.tap(find.text('Close Preview'));
    await tester.pumpAndSettle();

    // Switch to e-Way Bill tab and open Create Government e-Way Bill modal
    await tester.tap(find.text('e-Way Bill'));
    await tester.pumpAndSettle();
    expect(find.text('Government e-Way Bills Transport tracking'), findsOneWidget);
    await tester.tap(find.text('Dispatch New Bill'));
    await tester.pumpAndSettle();
    expect(find.text('Create Government e-Way Bill'), findsOneWidget);
    expect(find.text('CONSIGNOR / SENDER (FROM)'), findsOneWidget);
    expect(find.text('AUTO-FILL FROM SALES INVOICE (OPTIONAL)'), findsOneWidget);
    await tester.tap(find.byIcon(LucideIcons.x));
    await tester.pumpAndSettle();

    await tester.binding.setSurfaceSize(const Size(360, 800));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
