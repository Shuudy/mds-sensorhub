import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/async_state.dart';
import '../viewmodels/dashboard_viewmodel.dart';
import '../widgets/empty_view.dart';
import '../widgets/failure_view.dart';
import '../widgets/sensor_list_view.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SensorHub'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Actualiser',
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<DashboardViewModel>().load(),
          ),
        ],
      ),
      body: const _DashboardBody(),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DashboardViewModel>().state;

    return switch (state) {
      Loading() => const Center(child: CircularProgressIndicator()),
      Content(values: []) => const EmptyView(
        message: 'Aucun capteur pour le moment',
      ),
      Content(:final values) => SensorListView(sensors: values),
      Failure(:final message) => FailureView(
        message: message,
        onRetry: () => context.read<DashboardViewModel>().load(),
      ),
    };
  }
}
