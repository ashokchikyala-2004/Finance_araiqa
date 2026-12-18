import 'package:get/get_navigation/src/routes/get_route.dart';

import '../bindings/dashboard_binding.dart';
import '../bindings/ledger/ledger_workspace_binding.dart';
import '../bindings/ledger/journal_entries_binding.dart';
import '../bindings/ledger/petty_cash_entries_binding.dart';
import '../bindings/finance/opening_balances_binding.dart';
import '../bindings/finance/invoice_allocation_binding.dart';
import '../bindings/finance/budgets_binding.dart';
import '../bindings/finance/finance_period_close_binding.dart';
import '../bindings/reports/balance_sheet_report_binding.dart';
import '../bindings/reports/cash_flow_report_binding.dart';
import '../bindings/reports/profit_loss_report_binding.dart';
import '../bindings/reports/trial_balance_report_binding.dart';
import '../bindings/reports/tax_summary_report_binding.dart';
import '../bindings/reports/profitability_analysis_binding.dart';
import '../bindings/reports/budget_vs_actual_binding.dart';
import '../bindings/auth/lang_selection_binding.dart';
import '../bindings/auth/login_binding.dart';
import '../bindings/auth/otp_binding.dart';
import '../bindings/finance_splash_binding.dart';

import '../views/auth/lang_selection_view.dart';
import '../views/auth/login_page_view.dart';
import '../views/auth/otp_screen_view.dart';
import '../views/dashboard/dashboard_view.dart';
import '../views/ledger/ledger_workspace_view.dart';
import '../views/ledger/journal_entries_view.dart';
import '../views/ledger/petty_cash_entries_view.dart';
import '../views/finance/opening_balances_view.dart';
import '../views/finance/invoice_allocation_view.dart';
import '../views/finance/budgets_view.dart';
import '../views/finance/finance_period_close_view.dart';
import '../views/reports/views/balance_sheet_report_view.dart';
import '../views/reports/views/cash_flow_report_view.dart';
import '../views/reports/views/profit_loss_report_view.dart';
import '../views/reports/views/trial_balance_report_view.dart';
import '../views/reports/views/tax_summary_report_view.dart';
import '../views/reports/views/profitability_analysis_view.dart';
import '../views/reports/views/budget_vs_actual_view.dart';
import '../views/finance_splash_view.dart';

import 'app_routes.dart';

class AppPages {
  static const initialPage = Routes.splash;

  static final routes = [
    GetPage(
      name: Routes.splash,
      page: () => const FinanceSplashView(),
      binding: FinanceSplashBinding(),
    ),
    GetPage(
      name: Routes.langeSelection,
      page: () => const LangSelectionView(),
      binding: LangSelectionBindings(),
    ),
    GetPage(
      name: Routes.login,
      page: () => const LoginPageView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.otpPage,
      page: () => const OtpScreenView(),
      binding: OtpBinding(),
    ),
    GetPage(
      name: Routes.dashboard,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: Routes.ledgerWorkspace,
      page: () => const LedgerWorkspaceView(),
      binding: LedgerWorkspaceBinding(),
    ),
    GetPage(
      name: Routes.journalEntries,
      page: () => const JournalEntriesView(),
      binding: JournalEntriesBinding(),
    ),
    GetPage(
      name: Routes.pettyCashEntry,
      page: () => const PettyCashEntriesView(),
      binding: PettyCashEntriesBinding(),
    ),
    GetPage(
      name: Routes.openingBalances,
      page: () => const OpeningBalancesView(),
      binding: OpeningBalancesBinding(),
    ),
    GetPage(
      name: Routes.invoiceAllocation,
      page: () => const InvoiceAllocationView(),
      binding: InvoiceAllocationBinding(),
    ),
    GetPage(
      name: Routes.budgets,
      page: () => const BudgetsView(),
      binding: BudgetsBinding(),
    ),
    GetPage(
      name: Routes.financePeriodClose,
      page: () => const FinancePeriodCloseView(),
      binding: FinancePeriodCloseBinding(),
    ),
    GetPage(
      name: Routes.trialBalanceReport,
      page: () => const TrialBalanceReportView(),
      binding: TrialBalanceReportBinding(),
    ),
    GetPage(
      name: Routes.profitLossReport,
      page: () => const ProfitLossReportView(),
      binding: ProfitLossReportBinding(),
    ),
    GetPage(
      name: Routes.balanceSheetReport,
      page: () => const BalanceSheetReportView(),
      binding: BalanceSheetReportBinding(),
    ),
    GetPage(
      name: Routes.cashFlowReport,
      page: () => const CashFlowReportView(),
      binding: CashFlowReportBinding(),
    ),
    GetPage(
      name: Routes.taxSummaryReport,
      page: () => const TaxSummaryReportView(),
      binding: TaxSummaryReportBinding(),
    ),
    GetPage(
      name: Routes.profitabilityAnalysis,
      page: () => const ProfitabilityAnalysisView(),
      binding: ProfitabilityAnalysisBinding(),
    ),
    GetPage(
      name: Routes.budgetVsActual,
      page: () => const BudgetVsActualView(),
      binding: BudgetVsActualBinding(),
    ),
  ];
}
