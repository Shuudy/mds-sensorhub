import 'package:go_router/go_router.dart';

import '../pages/dashboard_page.dart';
import '../pages/sensor_detail_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const DashboardPage()),
    GoRoute(
      path: '/sensor/:sensorId',
      builder: (context, state) =>
          SensorDetailPage(sensorId: state.pathParameters['sensorId']!),
    ),
  ],
);
