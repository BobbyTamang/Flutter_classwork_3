import 'package:flutter/material.dart';

/// Number input used by the calculator pages.
class NumberField extends StatelessWidget {
  const NumberField(this.label, this.controller, {super.key});

  final String label;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
            decimal: true, signed: true),
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
