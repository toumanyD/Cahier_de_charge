import 'package:flutter/material.dart';
import 'package:smart_budget/core/services/expense_service.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class AddExpensePage extends StatefulWidget {
  const AddExpensePage({super.key});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final amountController = TextEditingController();
  final categoryController = TextEditingController();
  bool isRecurring = false;

  void saveExpense() async {
    if (amountController.text.isEmpty ||
        categoryController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les champs")),
      );
      return;
    }

    bool success = await ExpenseService.addExpense(
      double.parse(amountController.text),
      categoryController.text,
      isRecurring,
    );

    if (success) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Erreur lors de l'ajout")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter Dépense")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              label: "Montant",
              controller: amountController,
            ),
            const SizedBox(height: 15),
            CustomTextField(
              label: "Catégorie",
              controller: categoryController,
            ),
            const SizedBox(height: 15),

            SwitchListTile(
              title: const Text("Dépense récurrente"),
              value: isRecurring,
              onChanged: (value) {
                setState(() {
                  isRecurring = value;
                });
              },
            ),

            const SizedBox(height: 20),

            CustomButton(
              text: "Enregistrer",
              onPressed: saveExpense,
            )
          ],
        ),
      ),
    );
  }
}
