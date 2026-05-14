import 'package:flutter/material.dart';
import '../widgets/bottom_navigation_bar.dart';

class ClubsScreen extends StatelessWidget {
  const ClubsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF212121),
      appBar: AppBar(
        backgroundColor: const Color(0xFF212121),
        elevation: 0,
        title: const Text(
          'Kulüpler',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Örnek kulüp kartları
          _buildClubCard(
            context,
            'Matematik Odası',
            'Matematik sorularınızı paylaşın ve yardımlaşın',
            Icons.calculate,
            Colors.blue,
          ),
          const SizedBox(height: 16),
          _buildClubCard(
            context,
            'YKS Tayfa',
            'YKS hazırlık için birlikte çalışalım',
            Icons.school,
            Colors.red,
          ),
          const SizedBox(height: 16),
          _buildClubCard(
            context,
            'Fizik Kulübü',
            'Fizik soruları ve tartışmalar',
            Icons.science,
            Colors.orange,
          ),
          const SizedBox(height: 16),
          _buildClubCard(
            context,
            'Kimya Laboratuvarı',
            'Kimya sorularınızı burada paylaşın',
            Icons.biotech,
            Colors.green,
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavigationBar(
        currentIndex: 1, // Kulüpler aktif
      ),
    );
  }

  Widget _buildClubCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
  ) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$title açılıyor...'),
            backgroundColor: color,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF2D2D2D),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF3A3A3A)),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white.withOpacity(0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

