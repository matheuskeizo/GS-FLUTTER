import 'package:ionwatch/model/solar_event.dart';

List<SolarEvent> getAllSolarEvents() {
  return const [
    SolarEvent(
      id: "1",
      title: "Tempestade Geomagnética G3",
      kpIndex: 7.0,
      date: "10/05/2024",
      description:
          "Forte tempestade geomagnética causada por ejeção de massa coronal. Impactos reportados em GPS agrícola e redes de energia no Sul do Brasil.",
      severity: "high",
    ),
    SolarEvent(
      id: "2",
      title: "Tempestade G1",
      kpIndex: 5.0,
      date: "25/03/2024",
      description:
          "Tempestade moderada com interferência em sinais de comunicação via satélite em regiões de alta latitude.",
      severity: "moderate",
    ),
    SolarEvent(
      id: "3",
      title: "Atividade Solar Elevada",
      kpIndex: 4.0,
      date: "14/02/2024",
      description:
          "Aumento na atividade solar com possíveis interferências em sistemas de navegação GPS de precisão.",
      severity: "moderate",
    ),
    SolarEvent(
      id: "4",
      title: "Erupção Solar Classe X",
      kpIndex: 8.5,
      date: "14/05/2024",
      description:
          "Maior tempestade geomagnética em duas décadas. Produtores rurais perderam precisão no GPS. Operadoras de energia em protocolo de emergência.",
      severity: "severe",
    ),
    SolarEvent(
      id: "5",
      title: "Tempestade G2",
      kpIndex: 6.0,
      date: "02/04/2024",
      description:
          "Tempestade moderada-forte com impactos em transformadores de alta tensão e comunicações HF.",
      severity: "high",
    ),
    SolarEvent(
      id: "6",
      title: "Atividade Normal",
      kpIndex: 2.0,
      date: "01/06/2024",
      description:
          "Período de baixa atividade solar. Nenhum impacto significativo registrado.",
      severity: "low",
    ),
  ];
}

List<SolarEvent> getEventsBySeverity(String severity) {
  return getAllSolarEvents()
      .where((event) => event.severity == severity)
      .toList();
}
