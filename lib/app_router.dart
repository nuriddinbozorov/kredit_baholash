import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'presentation/providers/auth_provider.dart';
import 'presentation/screens/assessment/assessment_screen.dart';
import 'presentation/screens/auth/pin_screen.dart';
import 'presentation/screens/clients/client_detail_screen.dart';
import 'presentation/screens/clients/client_form_screen.dart';
import 'presentation/screens/clients/clients_screen.dart';
import 'presentation/screens/comparison/comparison_screen.dart';
import 'presentation/screens/dashboard/dashboard_screen.dart';
import 'presentation/screens/history/history_screen.dart';
import 'presentation/screens/reports/reports_screen.dart';
import 'presentation/screens/result/result_screen.dart';
import 'presentation/screens/settings/settings_screen.dart';
import 'presentation/screens/shell_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authStatus = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/dashboard',
    redirect: (context, state) {
      final status = authStatus.valueOrNull;
      if (status == null) return null;

      final isAuthPath =
          state.matchedLocation == '/pin' ||
          state.matchedLocation == '/setup-pin';

      if (status == AuthStatus.pinNotSet && !isAuthPath) {
        return '/setup-pin';
      }
      if (status == AuthStatus.unauthenticated && !isAuthPath) {
        return '/pin';
      }
      if (status == AuthStatus.authenticated && isAuthPath) {
        return '/dashboard';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/pin',
        builder: (context, state) => const PinScreen(),
      ),
      GoRoute(
        path: '/setup-pin',
        builder: (context, state) => const PinScreen(isSetup: true),
      ),

      // Assessment (baholash) — shell tashqarisida
      GoRoute(
        path: '/assessment/new',
        builder: (context, state) {
          final clientId =
              int.tryParse(state.uri.queryParameters['clientId'] ?? '');
          return AssessmentScreen(clientId: clientId);
        },
      ),

      // Natija ekrani
      GoRoute(
        path: '/result/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ResultScreen(assessmentId: id);
        },
      ),

      // Taqqoslash ekrani
      GoRoute(
        path: '/comparison/:applicationId',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['applicationId']!);
          return ComparisonScreen(applicationId: id);
        },
      ),

      // Mijoz qo'shish
      GoRoute(
        path: '/clients/add',
        builder: (context, state) => const ClientFormScreen(),
      ),

      // Mijoz tahrirlash
      GoRoute(
        path: '/clients/:id/edit',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ClientFormScreen(clientId: id);
        },
      ),

      // Mijoz detali
      GoRoute(
        path: '/clients/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ClientDetailScreen(clientId: id);
        },
      ),

      // Shell (bottom navigation)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ShellScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard',
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/clients',
                builder: (context, state) => const ClientsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                builder: (context, state) => const HistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/reports',
                builder: (context, state) => const ReportsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Sahifa topilmadi: ${state.error}')),
    ),
  );
});
