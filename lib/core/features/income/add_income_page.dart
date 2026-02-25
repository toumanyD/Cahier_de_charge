import 'package:flutter/material.dart';
import 'package:smart_budget/core/services/income_service.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class AddIncomePage extends StatefulWidget {
  const AddIncomePage({super.key});

  @override
  State<AddIncomePage> createState() => _AddIncomePageState();
}

class _AddIncomePageState extends State<AddIncomePage> {
  final amountController = TextEditingController();
  final categoryController = TextEditingController();
  bool isRecurring = false;

  void saveIncome() async {
    bool success = await IncomeService.addIncome(
      double.parse(amountController.text),
      categoryController.text,
      isRecurring,
    );

    if (success) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter Revenu")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(label: "Montant", controller: amountController),
            const SizedBox(height: 15),
            CustomTextField(label: "Catégorie", controller: categoryController),
            const SizedBox(height: 15),
            SwitchListTile(
              title: const Text("Revenu récurrent"),
              value: isRecurring,
              onChanged: (value) {
                setState(() {
                  isRecurring = value;
                });
              },
            ),
            const SizedBox(height: 20),
            CustomButton(text: "Enregistrer", onPressed: saveIncome)
          ],
        ),
      ),
    );
  }
}
