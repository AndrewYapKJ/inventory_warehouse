import 'package:flutter/material.dart';

class DummyLoginView extends StatelessWidget {
  final VoidCallback onLogin;
  const DummyLoginView({super.key, required this.onLogin});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(onPressed: onLogin, child: const Text('Login')),
      ),
    );
  }
}
