import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:my_new_app/app/controllers/dashboard/dashboard_controller.dart';
import 'package:my_new_app/app/controllers/ledger/ledger_workspace_controller.dart';
import 'package:my_new_app/app/controllers/reports/balance_sheet_report_controller.dart';
import 'package:my_new_app/app/controllers/reports/cash_flow_report_controller.dart';
import 'package:my_new_app/app/controllers/reports/profit_loss_report_controller.dart';
import 'package:my_new_app/app/controllers/reports/trial_balance_report_controller.dart';
import 'package:my_new_app/app/routes/app_pages.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/app/theme/app_theme.dart';
import 'package:my_new_app/app/views/dashboard/dashboard_view.dart';

void main() {
  testWidgets('bottom navigation switches dashboard pages', (tester) async {
    final controller = Get.put(DashboardController());

    await tester.pumpWidget(
      const GetMaterialApp(home: DashboardView()),
    );

    final homeIndicator = find.descendant(
      of: find.byKey(const ValueKey('dashboard-nav-indicator')),
      matching: find.byType(DecoratedBox),
    );
    final navigationTrack = find.byKey(const ValueKey('dashboard-nav-track'));
    expect(
      tester.getRect(homeIndicator).left - tester.getRect(navigationTrack).left,
      greaterThanOrEqualTo(8),
    );

    expect(find.text('Finance'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(
      tester
          .widget<Icon>(
            find.descendant(
              of: find.byKey(const ValueKey('dashboard-nav-Accounts')),
              matching: find.byIcon(Icons.account_tree_outlined),
            ),
          )
          .color,
      AppColors.textWhiteLight,
    );
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is ColoredBox && widget.color == AppColors.background,
      ),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('dashboard-nav-Pay/Rec')));
    await tester.pumpAndSettle();

    expect(controller.selectedIndex.value, 2);
    expect(find.text('Receipt Voucher'), findsWidgets);
    expect(
      tester.widget<Icon>(find.byIcon(Icons.swap_horiz)).color,
      AppColors.textDefaultLight,
    );

    final voucherIndicator = find.descendant(
      of: find.byKey(const ValueKey('voucher-tab-indicator')),
      matching: find.byType(Container),
    );
    final startIndicatorX = tester.getTopLeft(voucherIndicator).dx;
    await tester.tap(find.text('Accounts Payable'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(controller.selectedVoucherTab.value, 0);
    expect(controller.voucherPageController.page, greaterThan(0));
    expect(controller.voucherPageController.page, lessThan(1));
    expect(tester.getTopLeft(voucherIndicator).dx, lessThan(startIndicatorX));

    await tester.pumpAndSettle();
    expect(find.text('Payment Voucher'), findsWidgets);
    expect(find.text('New Payment'), findsOneWidget);

    await tester.tap(find.text('Accounts Receivable').first);
    await tester.pumpAndSettle();

    expect(controller.selectedVoucherTab.value, 1);
    expect(find.text('New Receipt'), findsOneWidget);

    Get.reset();
  });

  testWidgets('login button opens the dashboard', (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: Routes.login,
        getPages: AppPages.routes,
      ),
    );

    await tester.ensureVisible(find.text('Sign In to Finance'));
    await tester.tap(find.text('Sign In to Finance'));
    await tester.pumpAndSettle();

    expect(find.text('Finance'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('dashboard-nav-Accounts')));
    await tester.pumpAndSettle();

    expect(Get.currentRoute, Routes.dashboard);
    expect(find.text('Chart of Accounts'), findsWidgets);

    Get.reset();
  });

  testWidgets('chart of accounts supports group filtering and search',
      (tester) async {
    final controller = Get.put(DashboardController());

    await tester.pumpWidget(
      const GetMaterialApp(home: DashboardView()),
    );
    controller.updateIndex(1);
    await tester.pumpAndSettle();

    expect(find.text('Chart of Accounts'), findsWidgets);
    await tester.tap(find.text('Groups'));
    await tester.pumpAndSettle();

    expect(find.text('Current Assets'), findsOneWidget);
    expect(find.text('Cash Account'), findsNothing);

    controller.updateAccountSearch('bank');
    await tester.pumpAndSettle();

    expect(find.text('Bank Accounts'), findsOneWidget);
    expect(find.text('Current Assets'), findsNothing);

    Get.reset();
  });

  testWidgets('reports tab shows the finance reports screen', (tester) async {
    final controller = Get.put(DashboardController());

    await tester.pumpWidget(
      const GetMaterialApp(home: DashboardView()),
    );
    await tester.tap(find.byKey(const ValueKey('dashboard-nav-Reports')));
    await tester.pumpAndSettle();

    expect(controller.selectedIndex.value, 3);
    expect(find.text('Finance Reports'), findsWidgets);
    expect(find.text('Insights · FY 2026'), findsOneWidget);
    expect(
      find.text('All 8 accounting, tax, cash flow, and variance reports.'),
      findsOneWidget,
    );
    expect(find.text('General Ledger'), findsOneWidget);
    expect(find.text('Trial Balance'), findsOneWidget);
    final reportIndicator = find.descendant(
      of: find.byKey(const ValueKey('dashboard-nav-indicator')),
      matching: find.byType(DecoratedBox),
    );
    final navigationTrack = find.byKey(const ValueKey('dashboard-nav-track'));
    expect(
      tester.getRect(navigationTrack).right -
          tester.getRect(reportIndicator).right,
      greaterThanOrEqualTo(8),
    );

    Get.reset();
  });

  testWidgets('General Ledger report opens all three ledger tabs',
      (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: Routes.dashboard,
        getPages: AppPages.routes,
      ),
    );

    await tester.tap(find.byKey(const ValueKey('dashboard-nav-Reports')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('General Ledger'));
    await tester.pumpAndSettle();

    expect(find.text('Net Change'), findsOneWidget);
    final ledgerController = Get.find<LedgerWorkspaceController>();
    final tabIndicator = find.descendant(
      of: find.byType(AnimatedPositioned),
      matching: find.byType(Container),
    );
    final startingIndicatorX = tester.getTopLeft(tabIndicator).dx;

    await tester.tap(find.text('Journal Entry'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(ledgerController.pageController.page, greaterThan(0));
    expect(ledgerController.pageController.page, lessThan(1));
    expect(tester.getTopLeft(tabIndicator).dx, greaterThan(startingIndicatorX));
    await tester.pumpAndSettle();
    expect(find.text('New Journal Entry'), findsOneWidget);

    await tester.tap(find.text('Petty Cash'));
    await tester.pumpAndSettle();
    expect(find.text('Recent Petty Cash Vouchers'), findsOneWidget);

    Get.reset();
  });

  testWidgets('finance report cards open their bound report screens',
      (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: Routes.dashboard,
        getPages: AppPages.routes,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('dashboard-nav-Reports')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Trial Balance'));
    await tester.pumpAndSettle();
    expect(find.text('Account-level debit & credit balances'), findsNothing);
    expect(find.text('Dr 142,850.00'), findsOneWidget);
    expect(Get.isRegistered<TrialBalanceReportController>(), isTrue);
    await tester.tap(find.byIcon(Icons.arrow_back).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profit & Loss Statement'));
    await tester.pumpAndSettle();
    expect(find.text('USD 25750.00'), findsOneWidget);
    expect(Get.isRegistered<ProfitLossReportController>(), isTrue);
    await tester.tap(find.byIcon(Icons.arrow_back).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Balance Sheet'));
    await tester.pumpAndSettle();
    expect(find.text('Balance sheet is balanced'), findsOneWidget);
    expect(Get.isRegistered<BalanceSheetReportController>(), isTrue);
    await tester.tap(find.byIcon(Icons.arrow_back).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cash Flow Statement'));
    await tester.pumpAndSettle();
    expect(find.text('Cash Flow Activities'), findsOneWidget);
    expect(Get.isRegistered<CashFlowReportController>(), isTrue);
    await tester.tap(find.byKey(const ValueKey('dashboard-nav-Accounts')));
    await tester.pumpAndSettle();
    expect(Get.currentRoute, Routes.dashboard);
    expect(find.text('Chart of Accounts'), findsWidgets);

    Get.reset();
  });
}
