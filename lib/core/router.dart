
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mp_portal/features/auth/login_screen.dart';
import 'package:mp_portal/features/auth/onboarding_screen.dart';
import 'package:mp_portal/providers/constituency_provider.dart';
import 'package:mp_portal/features/dashboard/dashboard_screen.dart';
import 'package:mp_portal/features/development_themes/themes_screen.dart';
import 'package:mp_portal/features/development_themes/districts_overview_screen.dart';
import 'package:mp_portal/features/development_themes/taluks_overview_screen.dart';
import 'package:mp_portal/features/development_themes/villages_overview_screen.dart';
import 'package:mp_portal/features/development_themes/issue_clusters_screen.dart';
import 'package:mp_portal/features/development_themes/issue_details_screen.dart';
import 'package:mp_portal/features/map/map_screen.dart';
import 'package:mp_portal/features/recommendations/recommendations_screen.dart';
import 'package:mp_portal/features/analytics/analytics_screen.dart';
import 'package:mp_portal/features/reports/reports_screen.dart';
import 'package:mp_portal/features/settings/settings_screen.dart';
import 'package:mp_portal/shared/layout/main_layout.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/dashboard',
    redirect: (context, state) {
      final isOnboarded = ref.watch(constituencyProvider).isOnboarded;
      final isLoggingIn = state.uri.path == '/login';
      final isOnboarding = state.uri.path == '/onboarding';

      if (!isOnboarded && !isLoggingIn && !isOnboarding) {
        return '/onboarding';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainLayout(child: child);
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/themes',
            builder: (context, state) => const ThemesScreen(),
            routes: [
              GoRoute(
                path: 'category/:catId',
                builder: (context, state) {
                  final catId = state.pathParameters['catId']!;
                  return DistrictsOverviewScreen(categoryId: catId);
                },
                routes: [
                  GoRoute(
                    path: 'district/:distId',
                    builder: (context, state) {
                      final catId = state.pathParameters['catId']!;
                      final distId = state.pathParameters['distId']!;
                      return TaluksOverviewScreen(categoryId: catId, districtId: distId);
                    },
                    routes: [
                      GoRoute(
                        path: 'taluk/:talukId',
                        builder: (context, state) {
                          final catId = state.pathParameters['catId']!;
                          final distId = state.pathParameters['distId']!;
                          final talukId = state.pathParameters['talukId']!;
                          return VillagesOverviewScreen(
                            categoryId: catId,
                            districtId: distId,
                            talukId: talukId,
                          );
                        },
                        routes: [
                          GoRoute(
                            path: 'village/:villageId',
                            builder: (context, state) {
                              final catId = state.pathParameters['catId']!;
                              final distId = state.pathParameters['distId']!;
                              final talukId = state.pathParameters['talukId']!;
                              final villageId = state.pathParameters['villageId']!;
                              return IssueClustersScreen(
                                categoryId: catId,
                                districtId: distId,
                                talukId: talukId,
                                villageId: villageId,
                              );
                            },
                            routes: [
                              GoRoute(
                                path: 'issue/:issueId',
                                builder: (context, state) {
                                  final catId = state.pathParameters['catId']!;
                                  final distId = state.pathParameters['distId']!;
                                  final talukId = state.pathParameters['talukId']!;
                                  final villageId = state.pathParameters['villageId']!;
                                  final issueId = state.pathParameters['issueId']!;
                                  return IssueDetailsScreen(
                                    categoryId: catId,
                                    districtId: distId,
                                    talukId: talukId,
                                    villageId: villageId,
                                    issueId: issueId,
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/map',
            builder: (context, state) => const MapScreen(),
          ),
          GoRoute(
            path: '/recommendations',
            builder: (context, state) => const RecommendationsScreen(),
          ),
          GoRoute(
            path: '/analytics',
            builder: (context, state) => const AnalyticsScreen(),
          ),
          GoRoute(
            path: '/reports',
            builder: (context, state) => const ReportsScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
});
