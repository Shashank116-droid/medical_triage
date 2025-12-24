import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/triage_provider.dart';
import 'ui/triage_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => TriageProvider())],
      child: MaterialApp(
        title: 'Medical Triage AI',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(
            0xFFF5F5F7,
          ), // Light grey background
        ),
        home: const TriageScreen(),
      ),
    );
  }
}
