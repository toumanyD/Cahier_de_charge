import 'package:flutter/material.dart';
import 'package:smart_budget/core/services/income_service.dart';
import '../../models/income_model.dart';
import 'add_income_page.dart';

class IncomeListPage extends StatefulWidget {
  const IncomeListPage({super.key});

  @override
  State<IncomeListPage> createState() => _IncomeListPageState();
}

class _IncomeListPageState extends State<IncomeListPage> {
  List<Income> incomes = [];

  @override
  void initState() {
    super.initState();
    loadIncomes();
  }

  void loadIncomes() async {
    final data = await IncomeService.getIncomes();
    setState(() {
      incomes = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Revenus"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AddIncomePage()));
              loadIncomes();
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: incomes.length,
        itemBuilder: (context, index) {
          final income = incomes[index];
          return ListTile(
            title: Text("${income.amount} FCFA"),
            subtitle: Text(income.category),
          );
        },
      ),
    );
  }
}
