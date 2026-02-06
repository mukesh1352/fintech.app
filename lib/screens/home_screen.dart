import 'package:flutter/cupertino.dart';
import '../services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text("Fincheck"),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Text("Logout"),
          onPressed: () async {
            await AuthService.logout();
            if (!context.mounted) return;
            Navigator.pushReplacementNamed(context, "/login");
          },
        ),
      ),
      child: const Center(
        child: Text("Welcome to Fincheck"),
      ),
    );
  }
}
