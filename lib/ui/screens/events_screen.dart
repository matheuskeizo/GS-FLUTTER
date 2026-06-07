import 'package:flutter/material.dart';
import 'package:ionwatch/model/solar_event.dart';
import 'package:ionwatch/repository/solar_event_repository.dart';

class EventsScreen extends StatefulWidget {
  final ValueChanged<SolarEvent> onEventClick;

  const EventsScreen({super.key, required this.onEventClick});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  late List<SolarEvent> eventsState;
  String selectedFilter = "all";

  @override
  void initState() {
    super.initState();
    eventsState = getAllSolarEvents();
  }

  void _applyFilter(String filter) {
    setState(() {
      selectedFilter = filter;
      if (filter == "all") {
        eventsState = getAllSolarEvents();
      } else {
        eventsState = getEventsBySeverity(filter);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: const Text(
          "Eventos Solares",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Filtros
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _filterChip("Todos", "all"),
                  const SizedBox(width: 8),
                  _filterChip("Baixo", "low"),
                  const SizedBox(width: 8),
                  _filterChip("Moderado", "moderate"),
                  const SizedBox(width: 8),
                  _filterChip("Alto", "high"),
                  const SizedBox(width: 8),
                  _filterChip("Severo", "severe"),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Lista
            Expanded(
              child: eventsState.isEmpty
                  ? const Center(child: Text("Nenhum evento encontrado"))
                  : ListView.builder(
                      itemCount: eventsState.length,
                      itemBuilder: (context, index) {
                        final event = eventsState[index];
                        return _eventCard(event);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterChip(String label, String value) {
    final isSelected = selectedFilter == value;
    return GestureDetector(
      onTap: () => _applyFilter(value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.deepOrange : const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey[400],
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _eventCard(SolarEvent event) {
    return GestureDetector(
      onTap: () => widget.onEventClick(event),
      child: Card(
        color: const Color(0xFF1E1E1E),
        margin: const EdgeInsets.only(bottom: 10),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              // Kp badge
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: _severityColor(event.severity).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    event.kpIndex.toStringAsFixed(0),
                    style: TextStyle(
                      color: _severityColor(event.severity),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      event.date,
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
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
}
