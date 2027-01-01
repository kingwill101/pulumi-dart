import 'package:flutter/material.dart';

import '../theme.dart';

final class Headline extends StatelessWidget {
  const Headline({super.key, required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose your next lunch.',
          style: displayTextStyle(
            size: wide ? 42 : 30,
            height: 1.35,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Enter a location, mood, and budget. Genkit and Agent Platform suggest options and save your history to Cloud SQL.',
          style: TextStyle(
            color: LunchPalette.muted,
            fontSize: 15,
            height: 1.7,
          ),
        ),
      ],
    );
  }
}
