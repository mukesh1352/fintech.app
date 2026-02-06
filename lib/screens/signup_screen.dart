import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../services/auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  bool isLoading = false;

  Future<void> _signup() async {
    setState(() => isLoading = true);

    try {
      final res = await http.post(
        Uri.parse("http://10.0.2.2:8000/signup"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name.text,
          "email": email.text,
          "password": password.text,
        }),
      );

      if (res.statusCode == 200) {
        // Auto-login
        final loginRes = await http.post(
          Uri.parse("http://10.0.2.2:8000/login"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "email": email.text,
            "password": password.text,
          }),
        );

        final token = jsonDecode(loginRes.body)["access_token"];
        await AuthService.saveToken(token);

        if (!mounted) return;
        Navigator.pushReplacementNamed(context, "/home");
      }
    } catch (_) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text("Sign Up")),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CupertinoTextField(controller: name, placeholder: "Name"),
            CupertinoTextField(controller: email, placeholder: "Email"),
            CupertinoTextField(
              controller: password,
              placeholder: "Password",
              obscureText: true,
            ),
            const SizedBox(height: 20),
            CupertinoButton.filled(
              onPressed: isLoading ? null : _signup,
              child: const Text("Create Account"),
            ),
            CupertinoButton(
              child: const Text("Already have an account? Login"),
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, "/login"),
            ),
          ],
        ),
      ),
    );
  }
}
