import 'package:flutter/material.dart';
import 'package:smart_budget/core/features/dashboard/dashboard_page.dart';
import 'package:smart_budget/core/features/register_page.dart';
import 'package:smart_budget/core/services/auth_service.dart';
import 'package:smart_budget/core/utils/validators.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() async {
  if (_formKey.currentState!.validate()) {
    bool success = await AuthService.login(
      emailController.text,
      passwordController.text,
    );

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardPage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email ou mot de passe incorrect")),
      );
    }
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Smart Budget",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),

              CustomTextField(
                label: "Email",
                controller: emailController,
                validator: Validators.emailValidator,
              ),
              const SizedBox(height: 20),

              CustomTextField(
                label: "Mot de passe",
                controller: passwordController,
                obscureText: true,
                validator: Validators.passwordValidator,
              ),
              const SizedBox(height: 30),

              CustomButton(
                text: "Connexion",
                onPressed: login,
              ),

              const SizedBox(height: 15),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const RegisterPage()),
                  );
                },
                child: const Text("Créer un compte"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
