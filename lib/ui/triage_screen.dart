import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/triage_provider.dart';
import 'widgets/status_header.dart';
import 'widgets/prompt_card.dart';
import 'widgets/likely_cause_tile.dart';
import 'widgets/triage_question_card.dart';
import 'widgets/recommendation_card.dart';
import 'widgets/action_buttons.dart';
import 'theme/triage_colors.dart';

class TriageScreen extends StatefulWidget {
  const TriageScreen({super.key});

  @override
  State<TriageScreen> createState() => _TriageScreenState();
}

class _TriageScreenState extends State<TriageScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () =>
          Provider.of<TriageProvider>(context, listen: false).fetchTriageData(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Consumer<TriageProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.errorMessage != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Error loading data",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        provider.errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () => provider.fetchTriageData(),
                      child: const Text("Retry"),
                    ),
                  ],
                ),
              );
            }

            final data = provider.triageData;
            if (data == null) {
              return const Center(child: Text("No Data Available"));
            }

            return Column(
              children: [
                const StatusHeader(),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      PromptCard(
                        title: "Suspected Diagnosis",
                        content: data.suspectedDiagnosis,
                        icon: Icons.monitor_heart_outlined,
                      ),
                      const SizedBox(height: 20),
                      if (data.triageQuestion.isNotEmpty) ...[
                        TriageQuestionCard(question: data.triageQuestion),
                        const SizedBox(height: 20),
                      ],
                      const Text(
                        "Likely Causes",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: TriageColors.primaryText,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...data.differentialDiagnosis.map(
                        (diagnosis) => LikelyCauseTile(diagnosis: diagnosis),
                      ),
                      const SizedBox(height: 20),
                      RecommendationCard(recommendation: data.recommendation),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                const ActionButtons(),
              ],
            );
          },
        ),
      ),
    );
  }
}
