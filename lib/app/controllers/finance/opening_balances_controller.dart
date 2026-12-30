import 'dart:convert';

import 'package:get/get.dart';
import 'package:my_new_app/app/models/finance/opening_balance_model.dart';
import 'package:my_new_app/app/repositories/finance/finance_repository.dart';

class OpeningBalancesController extends GetxController {
  final balances = <OpeningBalanceModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final FinannceRepository _repository = FinannceRepository();

  @override
  void onInit() {
    super.onInit();
    fetchOpeningBalances();
  }

  Future<void> fetchOpeningBalances() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _repository.getopeningbalance();
      dynamic payload = response;
      try {
        if (response != null && response.data != null) payload = response.data;
      } catch (_) {}
      if (payload is String) payload = jsonDecode(payload);

      List data = const [];
      if (payload is Map && payload['data'] is List) {
        data = payload['data'] as List;
      } else if (payload is List) {
        data = payload;
      }

      balances.assignAll(
        data.whereType<Map>().map((item) =>
            OpeningBalanceModel.fromJson(Map<String, dynamic>.from(item))),
      );
    } catch (error) {
      errorMessage.value = 'Unable to load opening balances: $error';
    } finally {
      isLoading.value = false;
    }
  }
}
