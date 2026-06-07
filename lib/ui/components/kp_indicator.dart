import 'package:flutter/material.dart';

class KpIndicator extends StatelessWidget {
  final double currentKp;

  const KpIndicator({super.key, required this.currentKp});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E1E1E),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Índice Kp Atual",
              style: TextStyle(color: Colors.grey[500], fontSize: 13),
            ),
            const SizedBox(height: 8),
            Text(
              currentKp.toStringAsFixed(2),
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: _kpColor(currentKp),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _kpLabel(currentKp),
              style: TextStyle(
                color: _kpColor(currentKp),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: currentKp / 9.0,
                minHeight: 6,
                backgroundColor: Colors.grey[800],
                valueColor: AlwaysStoppedAnimation<Color>(_kpColor(currentKp)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _kpColor(double kp) {
    if (kp >= 7) return Colors.red;
    if (kp >= 5) return Colors.orange;
    if (kp >= 4) return Colors.yellow;
    return Colors.green;
  }

  String _kpLabel(double kp) {
    if (kp >= 7) return "TEMPESTADE FORTE";
    if (kp >= 5) return "TEMPESTADE MODERADA";
    if (kp >= 4) return "ATIVIDADE ELEVADA";
    return "NORMAL";
  }
}
