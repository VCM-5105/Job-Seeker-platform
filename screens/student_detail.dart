import 'package:flutter/material.dart';
import 'chat.dart';

class StudentDetail extends StatelessWidget {
  final String studentPhone;
  const StudentDetail({required this.studentPhone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Detail")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Chat with Student"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChatScreen(
                  from: "NSDC",
                  to: studentPhone,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
