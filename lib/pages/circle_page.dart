import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/number_field.dart';
import '../widgets/result_text.dart';

class CirclePage extends StatefulWidget {
  const CirclePage({super.key});

  @override
  State<CirclePage> createState() => _CirclePageState();
}

class _CirclePageState extends State<CirclePage> {
  final _radius = TextEditingController();
  String _result = '';

  void _calculate() {
    final r = double.tryParse(_radius.text.trim());
    setState(() {
      _result = (r == null || r < 0)
          ? 'Enter a valid radius'
          : 'Area: ${(pi * r * r).toStringAsFixed(2)}';
    });
  }

  @override
  void dispose() {
    _radius.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Area of Circle')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          NumberField('Radius', _radius),
          FilledButton(
              onPressed: _calculate, child: const Text('Calculate area')),
          ResultText(_result),
        ],
      ),
    );
  }
}
