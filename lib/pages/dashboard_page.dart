import 'package:flutter/material.dart';
import 'arithmetic_page.dart';
import 'circle_page.dart';
import 'interest_page.dart';
import 'students_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  Widget _tile(BuildContext context, String title, IconData icon,
      Color color, Widget page) {
    return Card(
      color: color,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => page)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.white),
            const SizedBox(height: 12),
            Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: [
          _tile(context, 'Arithmetic', Icons.calculate, Colors.indigo,
              const ArithmeticPage()),
          _tile(context, 'Area of Circle', Icons.circle_outlined, Colors.teal,
              const CirclePage()),
          _tile(context, 'Simple Interest', Icons.percent,
              Colors.deepOrange, const InterestPage()),
          _tile(context, 'Student Details', Icons.people, Colors.purple,
              const StudentsPage()),
        ],
      ),
    );
  }
}
