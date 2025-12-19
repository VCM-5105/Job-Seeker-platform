import 'package:flutter/material.dart';

import '../shared/models/nsdc.dart';
import '../shared/models/student.dart';
import '../shared/repository/in_memory_store.dart';
import 'student_home.dart';

class StudentLoginScreen extends StatefulWidget {
  const StudentLoginScreen({super.key});

  @override
  State<StudentLoginScreen> createState() => _StudentLoginScreenState();
}

class _StudentLoginScreenState extends State<StudentLoginScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  Nsdc? selectedNsdc;

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Job Seeker")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Student Registration",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Full Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Phone Number",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            DropdownButtonFormField<Nsdc>(
              decoration: const InputDecoration(
                labelText: "Select NSDC",
                border: OutlineInputBorder(),
              ),
              value: selectedNsdc,
              items: repository.nsdcs.map((nsdc) {
                return DropdownMenuItem(
                  value: nsdc,
                  child: Text(nsdc.name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedNsdc = value;
                });
              },
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _registerStudent,
                child: const Text("Register"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _registerStudent() {
    if (nameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        selectedNsdc == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields"),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    try {
      repository.registerStudent(
        Student(
          studentId: DateTime.now().millisecondsSinceEpoch.toString(),
          fullName: nameController.text.trim(),
          phoneNumber: phoneController.text.trim(),
          nsdcId: selectedNsdc!.nsdcId,
          registeredAt: DateTime.now(),
        ),
      );

      // ✅ FIXED NAVIGATION (NO PARAM)
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const StudentHomeScreen(),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceAll('Exception: ', ''),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
