import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'pages/dashboard_page.dart';
import 'pages/add_transaction_page.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const DashboardPage();
      },
    ),
    GoRoute(
      path: '/add',
      builder: (BuildContext context, GoRouterState state) {
        return const AddTransactionPage();
      },
    ),
  ],
);
