import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentsPage extends StatefulWidget {
  const StudentsPage({super.key});

  @override
  State<StudentsPage> createState() => _StudentsPageState();
}

class _StudentsPageState extends State<StudentsPage> {
  final _name = TextEditingController();
  final _roll = TextEditingController();
  final _course = TextEditingController();

  void _addStudent() {
    final name = _name.text.trim();
    final roll = _roll.text.trim();
    final course = _course.text.trim();
    if (name.isEmpty || roll.isEmpty || course.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Fill in all fields')));
      return;
    }
    setState(() => students.add(Student(name, roll, course)));
    _name.clear();
    _roll.clear();
    _course.clear();
  }

  // Alert dialog shown when the delete button is pressed.
  Future<void> _confirmDelete(Student student) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete student?'),
        content: Text('${student.name} will be removed from the list.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    setState(() => students.remove(student));
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${student.name} deleted')));
  }

  Widget _field(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }

  @override
  void dispose() {
    _name.dispose();
    _roll.dispose();
    _course.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _field('Name', _name),
          _field('Roll number', _roll),
          _field('Course', _course),
          FilledButton(
              onPressed: _addStudent, child: const Text('Add student')),
          const SizedBox(height: 16),
          if (students.isEmpty)
            const Center(child: Text('No students yet. Add one above.')),
          for (final s in students)
            Card(
              child: ListTile(
                title: Text(s.name),
                subtitle: Text('Roll: ${s.roll}, Course: ${s.course}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  tooltip: 'Delete',
                  onPressed: () => _confirmDelete(s),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
