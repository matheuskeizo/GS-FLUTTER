import 'package:flutter/material.dart';
import 'package:ionwatch/model/solar_event.dart';

class EventDetailScreen extends StatelessWidget {
  final SolarEvent? solarEvent;
  final VoidCallback onBackClick;

  const EventDetailScreen({
    super.key,
    required this.solarEvent,
    required this.onBackClick,
  });

  @override
  Widget build(BuildContext context) {
    if (solarEvent == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Erro")),
        body: const Center(child: Text("Evento não encontrado")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: const Text("Detalhes", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kp grande
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: _severityColor(solarEvent!.severity).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    "Kp ${solarEvent!.kpIndex.toStringAsFixed(1)}",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: _severityColor(solarEvent!.severity),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              solarEvent!.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              solarEvent!.date,
              style: TextStyle(color: Colors.grey[500], fontSize: 13),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _severityColor(solarEvent!.severity).withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _severityLabel(solarEvent!.severity),
                style: TextStyle(
                  color: _severityColor(solarEvent!.severity),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Descrição",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              solarEvent!.description,
              style: TextStyle(
                color: Colors.grey[300],
                fontSize: 14,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Setores Afetados",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            _impactRow("GPS e Navegação", solarEvent!.kpIndex >= 5),
            _impactRow("Rede Elétrica", solarEvent!.kpIndex >= 6),
            _impactRow("Comunicação Satélite", solarEvent!.kpIndex >= 4),
            _impactRow("Navegação Aérea", solarEvent!.kpIndex >= 7),
          ],
        ),
      ),
    );
  }

  Widget _impactRow(String label, bool affected) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: affected ? Colors.red : Colors.green,
            ),
          ),
          const SizedBox(width: 10),
          Text(label, style: TextStyle(color: Colors.grey[300], fontSize: 14)),
        ],
      ),
    );
  }

  Color _severityColor(String severity) {
    switch (severity) {
      case "severe":
        return Colors.red;
      case "high":
        return Colors.deepOrange;
      case "moderate":
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  String _severityLabel(String severity) {
    switch (severity) {
      case "severe":
        return "SEVERO";
      case "high":
        return "ALTO";
      case "moderate":
        return "MODERADO";
      default:
        return "BAIXO";
    }
  }
}
