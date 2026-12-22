import 'package:flutter/material.dart';
import '../widgets/number_field.dart';
import '../widgets/result_text.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _first = TextEditingController();
  final _second = TextEditingController();
  String _result = '';

  void _calculate(String op) {
    final a = double.tryParse(_first.text.trim());
    final b = double.tryParse(_second.text.trim());
    setState(() {
      if (a == null || b == null) {
        _result = 'Enter two valid numbers';
      } else if (op == '÷' && b == 0) {
        _result = 'Cannot divide by zero';
      } else {
        final value = switch (op) {
          '+' => a + b,
          '−' => a - b,
          '×' => a * b,
          _ => a / b,
        };
        _result = 'Result: ${value.toStringAsFixed(2)}';
      }
    });
  }

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          NumberField('First number', _first),
          NumberField('Second number', _second),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (final op in ['+', '−', '×', '÷'])
                FilledButton(
                  onPressed: () => _calculate(op),
                  child: Text(op, style: const TextStyle(fontSize: 22)),
                ),
            ],
          ),
          ResultText(_result),
        ],
      ),
    );
  }
}
