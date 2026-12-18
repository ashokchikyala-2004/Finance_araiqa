import 'package:get/get.dart';

class BudgetVsActualController extends GetxController {
  final fiscalYear = 'FY 2026'.obs;

  double get budget => 180000;
  double get actual => 115200;
  double get variance => actual - budget;
}
