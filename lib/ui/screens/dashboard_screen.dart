import 'package:flutter/material.dart';
import 'package:ionwatch/ui/components/kp_indicator.dart';
import 'package:ionwatch/ui/components/carousel_card.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback onEventsClick;
  final VoidCallback onRegionsClick;
  final VoidCallback onAlertsClick;

  const DashboardScreen({
    super.key,
    required this.onEventsClick,
    required this.onRegionsClick,
    required this.onAlertsClick,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentPage = 0;
  final PageController _pageController = PageController(viewportFraction: 0.85);

  final List<Map<String, dynamic>> carouselItems = [
    {
      "title": "Tempestade G3 Ativa",
      "subtitle": "Impacto em GPS agrícola no Sul e Centro-Oeste",
      "value": "Kp 7",
      "color": Colors.red,
    },
    {
      "title": "3 Estados em Alerta",
      "subtitle": "RS, MT e SP com setores em risco",
      "value": "3",
      "color": Colors.orange,
    },
    {
      "title": "Previsão 24h",
      "subtitle": "Tendência de queda na atividade",
      "value": "Kp 4",
      "color": Colors.yellow,
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: const Text(
          "IonWatch",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kp atual
            const Padding(
              padding: EdgeInsets.all(16),
              child: KpIndicator(currentKp: 5.67),
            ),

            // Carrossel
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text(
                "Resumo",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: 130,
              child: PageView.builder(
                controller: _pageController,
                itemCount: carouselItems.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final item = carouselItems[index];
                  return CarouselCard(
                    title: item["title"],
                    subtitle: item["subtitle"],
                    value: item["value"],
                    color: item["color"],
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            // Bolinhas indicadoras
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                carouselItems.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: _currentPage == index ? 16 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? Colors.deepOrange
                        : Colors.grey[700],
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Previsão
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Previsão",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: _forecastCard("24h", "Kp 6", Colors.red)),
                  const SizedBox(width: 8),
                  Expanded(child: _forecastCard("48h", "Kp 4", Colors.orange)),
                  const SizedBox(width: 8),
                  Expanded(child: _forecastCard("72h", "Kp 3", Colors.green)),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Navegação
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _navButton("Eventos Solares", widget.onEventsClick),
                  const SizedBox(height: 8),
                  _navButton("Regiões Monitoradas", widget.onRegionsClick),
                  const SizedBox(height: 8),
                  _navButton("Alertas Ativos", widget.onAlertsClick),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _forecastCard(String period, String value, Color color) {
    return Card(
      color: const Color(0xFF1E1E1E),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              period,
              style: TextStyle(color: Colors.grey[500], fontSize: 12),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navButton(String label, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: BorderSide(color: Colors.grey[700]!),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Text(label),
      ),
    );
  }
}
