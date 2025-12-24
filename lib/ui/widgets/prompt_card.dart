import 'package:flutter/material.dart';
import '../theme/triage_colors.dart';

class PromptCard extends StatelessWidget {
  final String title;
  final String content;
  final IconData icon;

  const PromptCard({
    super.key,
    required this.title,
    required this.content,
    this.icon = Icons.health_and_safety,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: TriageColors.promptCardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.withOpacity(0.1), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.amber.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            "Check for red-flag symptoms",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: TriageColors.secondaryText,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content.replaceAll('**', ''),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: TriageColors.primaryText,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
