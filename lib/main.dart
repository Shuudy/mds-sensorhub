import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'repositories/fake_sensor_repository.dart';
import 'repositories/sensor_repository.dart';
import 'routes/app_router.dart';
import 'viewmodels/dashboard_viewmodel.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<SensorRepository>(
          create: (_) => FakeSensorRepository(
            latency: const Duration(seconds: 2),
            shouldFail: false,
          ),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              DashboardViewModel(repository: context.read<SensorRepository>())
                ..load(),
        ),
      ],
      child: MaterialApp.router(
        title: 'SensorHub',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        routerConfig: appRouter,
      ),
    ),
  );
}
