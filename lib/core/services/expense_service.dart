import 'dart:convert';
import 'package:smart_budget/core/models/expense_model.dart';

import 'api_service.dart';

class ExpenseService {
  static Future<List<Expense>> getExpenses() async {
    final response = await ApiService.get("expenses");

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Expense.fromJson(e)).toList();
    }
    return [];
  }

  static Future<bool> addExpense(
      double amount, String category, bool isRecurring) async {
    final response = await ApiService.post("expenses", {
      "amount": amount,
      "category": category,
      "is_recurring": isRecurring,
      "date": DateTime.now().toString(),
    });

    return response.statusCode == 200;
  }
}
