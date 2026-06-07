import 'package:ionwatch/model/region.dart';
import 'package:ionwatch/model/infrastructure_sector.dart';

List<Region> getAllRegions() {
  return const [
    Region(
      state: "São Paulo",
      abbreviation: "SP",
      sectors: [
        InfrastructureSector(name: "Rede Elétrica", riskLevel: "moderate"),
        InfrastructureSector(name: "Telecomunicações", riskLevel: "low"),
        InfrastructureSector(name: "GPS Agrícola", riskLevel: "high"),
      ],
    ),
    Region(
      state: "Rio Grande do Sul",
      abbreviation: "RS",
      sectors: [
        InfrastructureSector(name: "Rede Elétrica", riskLevel: "high"),
        InfrastructureSector(name: "GPS Agrícola", riskLevel: "high"),
        InfrastructureSector(name: "Navegação Aérea", riskLevel: "moderate"),
      ],
    ),
    Region(
      state: "Minas Gerais",
      abbreviation: "MG",
      sectors: [
        InfrastructureSector(name: "Rede Elétrica", riskLevel: "moderate"),
        InfrastructureSector(name: "GPS Agrícola", riskLevel: "moderate"),
        InfrastructureSector(name: "Telecomunicações", riskLevel: "low"),
      ],
    ),
    Region(
      state: "Mato Grosso",
      abbreviation: "MT",
      sectors: [
        InfrastructureSector(name: "GPS Agrícola", riskLevel: "high"),
        InfrastructureSector(name: "Telecomunicações", riskLevel: "moderate"),
        InfrastructureSector(name: "Rede Elétrica", riskLevel: "low"),
      ],
    ),
    Region(
      state: "Paraná",
      abbreviation: "PR",
      sectors: [
        InfrastructureSector(name: "Rede Elétrica", riskLevel: "high"),
        InfrastructureSector(name: "GPS Agrícola", riskLevel: "moderate"),
        InfrastructureSector(name: "Navegação Aérea", riskLevel: "low"),
      ],
    ),
  ];
}
