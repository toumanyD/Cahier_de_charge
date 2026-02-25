import 'package:flutter/material.dart';
import 'package:smart_budget/core/services/expense_service.dart';
import '../../models/expense_model.dart';
import 'add_expense_page.dart';

class ExpenseListPage extends StatefulWidget {
  const ExpenseListPage({super.key});

  @override
  State<ExpenseListPage> createState() => _ExpenseListPageState();
}

class _ExpenseListPageState extends State<ExpenseListPage> {
  List<Expense> expenses = [];

  @override
  void initState() {
    super.initState();
    loadExpenses();
  }

  void loadExpenses() async {
    final data = await ExpenseService.getExpenses();
    setState(() {
      expenses = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Dépenses"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AddExpensePage(),
                ),
              );
              loadExpenses();
            },
          )
        ],
      ),
      body: expenses.isEmpty
          ? const Center(child: Text("Aucune dépense enregistrée"))
          : ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                final expense = expenses[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 15, vertical: 5),
                  child: ListTile(
                    leading: const Icon(Icons.money_off,
                        color: Colors.red),
                    title: Text("${expense.amount} FCFA"),
                    subtitle: Text(expense.category),
                  ),
                );
              },
            ),
    );
  }
}
