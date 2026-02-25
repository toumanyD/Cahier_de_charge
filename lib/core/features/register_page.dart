import 'package:flutter/material.dart';
import 'package:smart_budget/core/widgets/custom_button.dart';
import 'package:smart_budget/core/widgets/custom_textfield.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Inscription")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(label: "Nom", controller: nameController),
            const SizedBox(height: 15),
            CustomTextField(label: "Email", controller: emailController),
            const SizedBox(height: 15),
            CustomTextField(
              label: "Mot de passe",
              controller: passwordController,
              obscureText: true,
            ),
            const SizedBox(height: 25),
            CustomButton(
              text: "S'inscrire",
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
