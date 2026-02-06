import 'package:flutter/cupertino.dart';

import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'services/auth_service.dart';

void main() {
  runApp(const FincheckApp());
}

class FincheckApp extends StatelessWidget {
  const FincheckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: const CupertinoThemeData(brightness: Brightness.light),
      home: const RootDecider(),
      routes: {
        "/login": (_) => const LoginScreen(),
        "/signup": (_) => const SignupScreen(),
        "/home": (_) => const HomeScreen(),
      },
    );
  }
}

class RootDecider extends StatelessWidget {
  const RootDecider({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: AuthService.isLoggedIn(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const CupertinoPageScaffold(
            child: Center(child: CupertinoActivityIndicator()),
          );
        }

        return snapshot.data! ? const HomeScreen() : const LoginScreen();
      },
    );
  }
}
