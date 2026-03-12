// pages/widgets/seek_bar_mini.dart
import 'package:flutter/material.dart';

class SeekBarMini extends StatelessWidget {
  final double progression;
  final String tempsEcoule;
  final String tempsTotal;
  final ValueChanged<double>? onChanged;

  const SeekBarMini({
    super.key,
    required this.progression,
    required this.tempsEcoule,
    required this.tempsTotal,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(
          value: progression.clamp(0.0, 1.0),
          min: 0.0,
          max: 1.0,
          divisions: 1000,
          activeColor: Colors.deepOrangeAccent,
          inactiveColor: Colors.white.withOpacity(0.3),
          thumbColor: Colors.deepOrangeAccent,
          onChanged: onChanged,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tempsEcoule,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
              Text(
                tempsTotal,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
