import 'package:flutter/material.dart';
import 'package:smart_budget/core/models/expense_model.dart';
import 'package:smart_budget/core/models/income_model.dart';

class BudgetProvider extends ChangeNotifier {
  List<Income> _incomes = [];
  List<Expense> _expenses = [];
  double _monthlyBudget = 0;

  List<Income> get incomes => _incomes;
  List<Expense> get expenses => _expenses;
  double get monthlyBudget => _monthlyBudget;

  double get totalIncome =>
      _incomes.fold(0, (sum, item) => sum + item.amount);
  double get totalExpense =>
      _expenses.fold(0, (sum, item) => sum + item.amount);
  double get balance => totalIncome - totalExpense;

  void setMonthlyBudget(double budget) {
    _monthlyBudget = budget;
    notifyListeners();
  }

  void setIncomes(List<Income> list) {
    _incomes = list;
    notifyListeners();
  }

  void setExpenses(List<Expense> list) {
    _expenses = list;
    notifyListeners();
  }

  bool get isOverBudget => totalExpense > _monthlyBudget;
}