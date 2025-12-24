import 'package:flutter/material.dart';
import '../../data/models/triage_response.dart';
import '../theme/triage_colors.dart';

class LikelyCauseTile extends StatelessWidget {
  final DifferentialDiagnosis diagnosis;

  const LikelyCauseTile({super.key, required this.diagnosis});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color badgeColor;

    switch (diagnosis.likelihood.toUpperCase()) {
      case 'HIGH':
        bgColor = TriageColors.highRiskBg;
        badgeColor = TriageColors.highRiskBadge;
        break;
      case 'MED':
        bgColor = TriageColors.medRiskBg;
        badgeColor = TriageColors.medRiskBadge;
        break;
      case 'LOW':
      default:
        bgColor = TriageColors.lowRiskBg;
        badgeColor = TriageColors.lowRiskBadge;
        break;
    }

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutQuart,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              bgColor,
              bgColor.withOpacity(0.8), // Subtle gradient
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      diagnosis.name.replaceAll('**', ''),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: badgeColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      diagnosis.likelihood.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              if (diagnosis.whyConsidered.isNotEmpty)
                Text(
                  diagnosis.whyConsidered.replaceAll('**', ''),
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF333333),
                  ),
                ),
              if (diagnosis.ruleOut.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  diagnosis.ruleOut.replaceAll('**', ''),
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF555555),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
