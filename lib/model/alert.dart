class SolarAlert {
  final String id;
  final String title;
  final String region;
  final String sector;
  final String severity;
  final String message;
  final String timestamp;
  final bool isActive;

  const SolarAlert({
    required this.id,
    required this.title,
    required this.region,
    required this.sector,
    required this.severity,
    required this.message,
    required this.timestamp,
    required this.isActive,
  });
}
