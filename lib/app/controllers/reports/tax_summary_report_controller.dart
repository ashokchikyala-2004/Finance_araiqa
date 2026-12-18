import 'package:get/get.dart';

class TaxSummaryReportController extends GetxController {
  final fiscalYear = 'FY 2026'.obs;

  double get totalSales => 64200;
  double get salesTaxLiability => 3210;
}
