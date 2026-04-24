import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/earthquake_provider.dart';

class AlertOverlay extends StatefulWidget {
  const AlertOverlay({super.key});

  @override
  State<AlertOverlay> createState() => _AlertOverlayState();
}

class _AlertOverlayState extends State<AlertOverlay> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<EarthquakeProvider>(
      builder: (context, provider, child) {
        if (!provider.isAlertActive) return const SizedBox.shrink();

        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Material(
              color: Colors.red.withOpacity(_controller.value * 0.8 + 0.2),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.warning_amber_rounded, size: 120, color: Colors.white),
                      const SizedBox(height: 40),
                      const Semantics(
                        label: "Deprem Uyarısı: Çök Kapan Tutun",
                        header: true,
                        child: Text(
                          "DEPREM UYARISI!",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.black,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "ÇÖK - KAPAN - TUTUN",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.yellow,
                        ),
                      ),
                      const Spacer(),
                      Semantics(
                        button: true,
                        label: "Güvendeyim butonu",
                        child: ElevatedButton(
                          onPressed: () => provider.dismissAlert(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.red,
                            minimumSize: const Size(double.infinity, 80),
                          ),
                          child: const Text("GÜVENDEYİM"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
