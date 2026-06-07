class SolarEvent {
  final String id;
  final String title;
  final double kpIndex;
  final String date;
  final String description;
  final String severity;

  const SolarEvent({
    required this.id,
    required this.title,
    required this.kpIndex,
    required this.date,
    required this.description,
    required this.severity,
  });
}
