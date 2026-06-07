import 'package:flutter/material.dart';
import 'package:ionwatch/model/alert.dart';
import 'package:ionwatch/repository/alert_repository.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  late List<SolarAlert> alertsState;
  bool showActiveOnly = true;

  @override
  void initState() {
    super.initState();
    alertsState = getActiveAlerts();
  }

  void _toggleFilter() {
    setState(() {
      showActiveOnly = !showActiveOnly;
      alertsState = showActiveOnly ? getActiveAlerts() : getAllAlerts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: const Text("Alertas", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          TextButton(
            onPressed: _toggleFilter,
            child: Text(
              showActiveOnly ? "Ver todos" : "Só ativos",
              style: const TextStyle(color: Colors.deepOrange, fontSize: 13),
            ),
          ),
        ],
      ),
      body: alertsState.isEmpty
          ? const Center(
              child: Text(
                "Nenhum alerta",
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: alertsState.length,
              itemBuilder: (context, index) {
                final alert = alertsState[index];
                return Card(
                  color: const Color(0xFF1E1E1E),
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: alert.isActive
                                    ? _severityColor(alert.severity)
                                    : Colors.grey,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                alert.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          alert.message,
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "${alert.region} • ${alert.timestamp}",
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Color _severityColor(String severity) {
    switch (severity) {
      case "high":
        return Colors.red;
      case "moderate":
        return Colors.orange;
      default:
        return Colors.green;
    }
  }
}
