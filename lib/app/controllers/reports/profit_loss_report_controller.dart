import 'package:get/get.dart';

class ProfitLossReportController extends GetxController {
  final basis = 'Accrual'.obs;
  final businessUnit = 'main'.obs;

  static const totalIncome = 64200.0;
  static const totalExpenses = 38450.0;

  double get netProfit => totalIncome - totalExpenses;
}
