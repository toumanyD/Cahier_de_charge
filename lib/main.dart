import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_budget/core/features/auth/login_page.dart';
import 'core/providers/budget_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BudgetProvider()),
      ],
      child: const SmartBudgetApp(),
    ),
  );
}

class SmartBudgetApp extends StatelessWidget {
  const SmartBudgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Budget',
      theme: ThemeData(primaryColor: Colors.green),
      home: const LoginPage(),
    );
  }
}