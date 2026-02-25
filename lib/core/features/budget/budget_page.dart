import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_budget/core/providers/budget_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class BudgetPage extends StatefulWidget {
  const BudgetPage({super.key});

  @override
  State<BudgetPage> createState() => _BudgetPageState();
}

class _BudgetPageState extends State<BudgetPage> {
  final budgetController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final budgetProvider = Provider.of<BudgetProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Budget Mensuel")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              label: "Budget mensuel (FCFA)",
              controller: budgetController,
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: "Enregistrer",
              onPressed: () {
                double budget = double.tryParse(budgetController.text) ?? 0;
                budgetProvider.setMonthlyBudget(budget);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Budget enregistré !")),
                );
              },
            ),
            const SizedBox(height: 30),
            Text(
              "Total dépenses : ${budgetProvider.totalExpense} FCFA",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            if (budgetProvider.isOverBudget)
              const Text(
                "⚠️ Attention : Budget dépassé !",
                style: TextStyle(fontSize: 18, color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }
}