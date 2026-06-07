import 'package:ionwatch/model/alert.dart';

List<SolarAlert> getAllAlerts() {
  return const [
    SolarAlert(
      id: "1",
      title: "GPS Agrícola - RS",
      region: "Rio Grande do Sul",
      sector: "GPS Agrícola",
      severity: "high",
      message:
          "Perda de precisão no GPS de maquinário agrícola prevista para as próximas 6h.",
      timestamp: "28/05/2024 14:30",
      isActive: true,
    ),
    SolarAlert(
      id: "2",
      title: "Rede Elétrica - SP",
      region: "São Paulo",
      sector: "Rede Elétrica",
      severity: "moderate",
      message: "Possíveis flutuações em transformadores de alta tensão.",
      timestamp: "28/05/2024 12:15",
      isActive: true,
    ),
    SolarAlert(
      id: "3",
      title: "Telecomunicações - MT",
      region: "Mato Grosso",
      sector: "Telecomunicações",
      severity: "moderate",
      message:
          "Interferência em comunicações HF. Regiões remotas podem perder sinal.",
      timestamp: "28/05/2024 10:00",
      isActive: true,
    ),
    SolarAlert(
      id: "4",
      title: "Navegação Aérea - PR",
      region: "Paraná",
      sector: "Navegação Aérea",
      severity: "low",
      message: "Monitoramento preventivo ativado para navegação aérea.",
      timestamp: "27/05/2024 22:45",
      isActive: false,
    ),
    SolarAlert(
      id: "5",
      title: "GPS Agrícola - MT",
      region: "Mato Grosso",
      sector: "GPS Agrícola",
      severity: "high",
      message: "Desvio estimado de até 3 metros. Pausar operações de precisão.",
      timestamp: "28/05/2024 08:20",
      isActive: true,
    ),
  ];
}

List<SolarAlert> getActiveAlerts() {
  return getAllAlerts().where((alert) => alert.isActive).toList();
}
