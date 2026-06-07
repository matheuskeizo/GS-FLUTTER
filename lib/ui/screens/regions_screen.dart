import 'package:flutter/material.dart';
import 'package:ionwatch/model/region.dart';
import 'package:ionwatch/repository/region_repository.dart';

class RegionsScreen extends StatefulWidget {
  const RegionsScreen({super.key});

  @override
  State<RegionsScreen> createState() => _RegionsScreenState();
}

class _RegionsScreenState extends State<RegionsScreen> {
  late List<Region> regionsState;
  Region? selectedRegion;

  @override
  void initState() {
    super.initState();
    regionsState = getAllRegions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: const Text("Regiões", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Seletor de estado
            SizedBox(
              height: 60,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: regionsState.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final region = regionsState[index];
                  final isSelected = selectedRegion == region;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedRegion = region;
                      });
                    },
                    child: Container(
                      width: 56,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.deepOrange
                            : const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          region.abbreviation,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            // Detalhe da região selecionada
            if (selectedRegion != null) ...[
              Text(
                selectedRegion!.state,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Setores de infraestrutura:",
                style: TextStyle(color: Colors.grey[500], fontSize: 13),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: selectedRegion!.sectors.length,
                  itemBuilder: (context, index) {
                    final sector = selectedRegion!.sectors[index];
                    return Card(
                      color: const Color(0xFF1E1E1E),
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        title: Text(
                          sector.name,
                          style: const TextStyle(color: Colors.white),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _riskColor(
                              sector.riskLevel,
                            ).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _riskLabel(sector.riskLevel),
                            style: TextStyle(
                              color: _riskColor(sector.riskLevel),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ] else
              const Expanded(
                child: Center(
                  child: Text(
                    "Selecione um estado acima",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _riskColor(String level) {
    switch (level) {
      case "high":
        return Colors.red;
      case "moderate":
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  String _riskLabel(String level) {
    switch (level) {
      case "high":
        return "ALTO";
      case "moderate":
        return "MODERADO";
      default:
        return "BAIXO";
    }
  }
}
