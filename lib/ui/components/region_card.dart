import 'package:flutter/material.dart';
import 'package:ionwatch/model/infrastructure_sector.dart';

class RegionCard extends StatelessWidget {
  final InfrastructureSector sector;

  const RegionCard({super.key, required this.sector});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E1E2C),
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getRiskColor(sector.riskLevel).withOpacity(0.2),
        ),
        title: Text(sector.name, style: const TextStyle(color: Colors.white)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: _getRiskColor(sector.riskLevel).withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            _getRiskLabel(sector.riskLevel),
            style: TextStyle(
              color: _getRiskColor(sector.riskLevel),
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  Color _getRiskColor(String riskLevel) {
    switch (riskLevel) {
      case "high":
        return Colors.red;
      case "moderate":
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  String _getRiskLabel(String riskLevel) {
    switch (riskLevel) {
      case "high":
        return "ALTO";
      case "moderate":
        return "MODERADO";
      default:
        return "BAIXO";
    }
  }

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case "bolt":
        return Icons.bolt;
      case "cell_tower":
        return Icons.cell_tower;
      case "agriculture":
        return Icons.agriculture;
      case "flight":
        return Icons.flight;
      default:
        return Icons.info;
    }
  }
}
