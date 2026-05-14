import 'package:flutter/material.dart';

class ReportsScreen extends StatelessWidget {
  final String answer;
  final String solution;

  const ReportsScreen({
    super.key,
    required this.answer,
    required this.solution,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF212121),
      appBar: AppBar(
        backgroundColor: const Color(0xFF212121),
        elevation: 0,
        title: const Text(
          'Raporlar',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: const Center(
        child: Text(
          'Raporlar Ekranı',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}

