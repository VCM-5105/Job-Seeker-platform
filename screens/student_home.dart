import 'package:flutter/material.dart';

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  final List<Map<String, String>> jobs = const [
    {
      'title': 'Electrician',
      'company': 'Tata Power',
      'location': 'Delhi',
    },
    {
      'title': 'Welder',
      'company': 'L&T',
      'location': 'Mumbai',
    },
    {
      'title': 'Helper',
      'company': 'Reliance',
      'location': 'Ahmedabad',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Jobs'),
      ),
      body: ListView.builder(
        itemCount: jobs.length,
        itemBuilder: (context, index) {
          final job = jobs[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.work, color: Colors.blue),
              title: Text(job['title']!),
              subtitle: Text(
                '${job['company']} • ${job['location']}',
              ),
            ),
          );
        },
      ),
    );
  }
}
