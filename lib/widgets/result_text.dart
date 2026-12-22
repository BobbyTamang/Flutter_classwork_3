import 'package:flutter/material.dart';

/// Large centred result text.
class ResultText extends StatelessWidget {
  const ResultText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Text(text,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall),
    );
  }
}
