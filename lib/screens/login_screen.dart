import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;

  Future<void> _login() async {
    setState(() => isLoading = true);

    try {
      final res = await http.post(
        Uri.parse("http://10.0.2.2:8000/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": emailController.text.trim(),
          "password": passwordController.text,
        }),
      );

      if (!mounted) return;
      setState(() => isLoading = false);

      if (res.statusCode == 200) {
        final token = jsonDecode(res.body)["access_token"];
        await AuthService.saveToken(token);

        Navigator.pushReplacementNamed(context, "/home");
      } else {
        _error("Invalid credentials");
      }
    } catch (_) {
      _error("Server unreachable");
    }
  }

  void _error(String msg) {
    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text("Error"),
        content: Text(msg),
        actions: [
          CupertinoDialogAction(
            child: const Text("OK"),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text("Login")),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CupertinoTextField(
              controller: emailController,
              placeholder: "Email",
            ),
            const SizedBox(height: 12),
            CupertinoTextField(
              controller: passwordController,
              placeholder: "Password",
              obscureText: true,
            ),
            const SizedBox(height: 20),
            CupertinoButton.filled(
              onPressed: isLoading ? null : _login,
              child: isLoading
                  ? const CupertinoActivityIndicator()
                  : const Text("Login"),
            ),
            CupertinoButton(
              child: const Text("Create an account"),
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, "/signup"),
            ),
          ],
        ),
      ),
    );
  }
}
