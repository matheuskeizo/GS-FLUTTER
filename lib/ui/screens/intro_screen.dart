import 'package:flutter/material.dart';

class IntroScreen extends StatefulWidget {
  final VoidCallback onStart;

  const IntroScreen({super.key, required this.onStart});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  int currentPage = 0;

  final List<Map<String, String>> pages = const [
    {
      "title": "Clima Espacial em Tempo Real",
      "description":
          "Acompanhe o índice Kp e saiba quando tempestades geomagnéticas podem afetar a infraestrutura terrestre.",
    },
    {
      "title": "Alertas de Impacto",
      "description":
          "Receba informações sobre quais setores estão em risco: energia, GPS agrícola, telecomunicações e navegação.",
    },
    {
      "title": "Monitoramento Regional",
      "description":
          "Veja o nível de risco por estado brasileiro e tome decisões antes que o impacto aconteça.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final page = pages[currentPage];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.deepOrange.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    "${currentPage + 1}",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                page["title"]!,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                page["description"]!,
                style: TextStyle(fontSize: 15, color: Colors.grey[400]),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              // Indicadores
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  pages.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: currentPage == index ? 20 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: currentPage == index
                          ? Colors.deepOrange
                          : Colors.grey[700],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (currentPage > 0)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          currentPage--;
                        });
                      },
                      child: const Text("Voltar"),
                    )
                  else
                    const SizedBox(width: 80),
                  ElevatedButton(
                    onPressed: () {
                      if (currentPage < pages.length - 1) {
                        setState(() {
                          currentPage++;
                        });
                      } else {
                        widget.onStart();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      currentPage < pages.length - 1 ? "Próximo" : "Começar",
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
