import 'package:get/get.dart';

class BalanceSheetReportController extends GetxController {
  static const reportDate = '16 Dec 2026';
  static const totalAssets = 191170.0;
  static const totalLiabilities = 19450.0;
  static const totalEquity = 171720.0;

  bool get isBalanced => totalAssets == totalLiabilities + totalEquity;
}
