import 'package:ionwatch/model/infrastructure_sector.dart';

class Region {
  final String state;
  final String abbreviation;
  final List<InfrastructureSector> sectors;

  const Region({
    required this.state,
    required this.abbreviation,
    required this.sectors,
  });
}
