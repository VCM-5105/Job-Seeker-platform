import 'package:flutter/material.dart';
import 'dashboard.dart';

class NsdcAdminLogin extends StatelessWidget {
  const NsdcAdminLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("NSDC Admin Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: "Email / Admin Code",
                hintText: "admin@nsdc.com or NSDC123",
              ),
            ),
            const SizedBox(height: 10),
            const TextField(
              decoration: InputDecoration(
                labelText: "Password / 6-digit code",
              ),
              obscureText: true,
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                // Fake auth – always success
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const Dashboard(),
                  ),
                );
              },
              child: const Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
