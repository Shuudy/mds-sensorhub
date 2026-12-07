import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/dashboard_viewmodel.dart';

class SensorDetailPage extends StatelessWidget {
  const SensorDetailPage({super.key, required this.sensorId});

  final String sensorId;

  @override
  Widget build(BuildContext context) {
    final sensor = context.watch<DashboardViewModel>().sensorById(sensorId);

    return Scaffold(
      appBar: AppBar(
        title: Text('Capteur : ${sensor?.room ?? sensorId}'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: sensor == null
          ? const Center(child: Text('Capteur introuvable'))
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('État : ${sensor.isOnline ? "En ligne" : "Hors ligne"}'),
                  const SizedBox(height: 16),
                  Text('Température : ${sensor.temperature}°C'),
                  const SizedBox(height: 8),
                  Text('Humidité : ${sensor.humidity}%'),
                  const SizedBox(height: 8),
                  const Text('Batterie : 82%'),
                  const SizedBox(height: 8),
                  const Text('Dernière mesure : Il y a 5 min'),
                ],
              ),
            ),
    );
  }
}
