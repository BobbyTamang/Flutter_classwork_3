import 'package:flutter/material.dart';
import '../widgets/number_field.dart';
import '../widgets/result_text.dart';

class InterestPage extends StatefulWidget {
  const InterestPage({super.key});

  @override
  State<InterestPage> createState() => _InterestPageState();
}

class _InterestPageState extends State<InterestPage> {
  final _principal = TextEditingController();
  final _rate = TextEditingController();
  final _time = TextEditingController();
  String _result = '';

  void _calculate() {
    final p = double.tryParse(_principal.text.trim());
    final r = double.tryParse(_rate.text.trim());
    final t = double.tryParse(_time.text.trim());
    setState(() {
      if (p == null || r == null || t == null || p < 0 || r < 0 || t < 0) {
        _result = 'Enter valid positive values';
      } else {
        final interest = p * r * t / 100;
        _result = 'Simple interest: ${interest.toStringAsFixed(2)}\n'
            'Total amount: ${(p + interest).toStringAsFixed(2)}';
      }
    });
  }

  @override
  void dispose() {
    _principal.dispose();
    _rate.dispose();
    _time.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Interest')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          NumberField('Principal', _principal),
          NumberField('Rate (% per year)', _rate),
          NumberField('Time (years)', _time),
          FilledButton(
              onPressed: _calculate, child: const Text('Calculate interest')),
          ResultText(_result),
        ],
      ),
    );
  }
}
