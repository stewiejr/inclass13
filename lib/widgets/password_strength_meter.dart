import 'package:flutter/material.dart';

class PasswordStrengthMeter extends StatelessWidget {
  final double strength; // 0.0 to 1.0

  const PasswordStrengthMeter({super.key, required this.strength});

  @override
  Widget build(BuildContext context) {
    Color strengthColor = Colors.grey[300]!;
    String strengthText = "Weak";

    if (strength > 0.8) {
      strengthColor = Colors.green; // [cite: 35]
      strengthText = "Very Strong";
    } else if (strength > 0.5) {
      strengthColor = Colors.lightGreen; // [cite: 35]
      strengthText = "Strong";
    } else if (strength > 0.25) {
      strengthColor = Colors.orange;
      strengthText = "Medium";
    } else if (strength > 0) {
      strengthColor = Colors.red; // [cite: 35]
      strengthText = "Weak";
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: strength,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(strengthColor),
            ),
          ),
        ),
        const SizedBox(height: 4),
        if (strength > 0)
          Text(
            strengthText,
            style: TextStyle(color: strengthColor, fontSize: 12),
          ),
      ],
    );
  }
}