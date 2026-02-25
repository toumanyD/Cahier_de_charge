import 'dart:convert';
import 'package:smart_budget/core/models/income_model.dart';

import 'api_service.dart';

class IncomeService {
  static Future<List<Income>> getIncomes() async {
    final response = await ApiService.get("incomes");

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Income.fromJson(e)).toList();
    }
    return [];
  }

  static Future<bool> addIncome(
      double amount, String category, bool isRecurring) async {
    final response = await ApiService.post("incomes", {
      "amount": amount,
      "category": category,
      "is_recurring": isRecurring,
      "date": DateTime.now().toString(),
    });

    return response.statusCode == 200;
  }
}
