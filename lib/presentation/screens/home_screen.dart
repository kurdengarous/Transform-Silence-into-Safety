import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/earthquake_provider.dart';
import '../widgets/alert_overlay.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SessizDeprem"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
            tooltip: "Ayarlar",
          ),
        ],
      ),
      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: () => context.read<EarthquakeProvider>().fetchEarthquakes(),
            child: Consumer<EarthquakeProvider>(
              builder: (context, provider, child) {
                if (provider.earthquakes.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: provider.earthquakes.length,
                  itemBuilder: (context, index) {
                    final eq = provider.earthquakes[index];
                    return Semantics(
                      label: "${eq.location} bölgesinde ${eq.magnitude} büyüklüğünde deprem",
                      child: Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        color: eq.magnitude >= 4.0 ? Colors.red.withOpacity(0.1) : null,
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          leading: CircleAvatar(
                            backgroundColor: eq.magnitude >= 4.0 ? Colors.red : Colors.yellow,
                            foregroundColor: Colors.black,
                            radius: 30,
                            child: Text(
                              eq.magnitude.toString(),
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                            ),
                          ),
                          title: Text(
                            eq.location,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          subtitle: Text(
                            DateFormat('dd.MM.yyyy HH:mm').format(eq.time),
                            style: const TextStyle(fontSize: 16),
                          ),
                          trailing: const Icon(Icons.chevron_right),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const AlertOverlay(),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.book),
                label: const Text("GÜVENLİK REHBERİ"),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.contact_phone),
                label: const Text("YAKINLARIM"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
