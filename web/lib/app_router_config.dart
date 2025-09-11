import 'package:go_router/go_router.dart';
import 'views/dummy_login_view.dart';
import 'views/app_shell.dart';
import 'views/dashboard_view.dart';
import 'views/inventory_view.dart';
import 'views/inventory_update_view.dart';
import 'views/settings_view.dart';

class AppRouterConfig {
  static GoRouter createRouter({
    required bool loggedIn,
    required void Function() onLogin,
  }) {
    return GoRouter(
      initialLocation: loggedIn ? '/dashboard' : '/login',
      routes: [
        GoRoute(
          path: '/login',
          builder: (context, state) => DummyLoginView(onLogin: onLogin),
        ),
        ShellRoute(
          builder: (context, state, child) {
            final index = _getIndexFromLocation(state.matchedLocation);
            return AppShell(
              selectedIndex: index,
              onDestinationSelected: (idx) {
                final loc = _getLocationFromIndex(idx);
                if (loc != null) context.go(loc);
              },
              child: child,
            );
          },
          routes: [
            GoRoute(
              path: '/dashboard',
              builder: (context, state) => const DashboardView(),
            ),
            GoRoute(
              path: '/inventory',
              builder: (context, state) => InventoryView(),
            ),
            GoRoute(
              path: '/update',
              builder: (context, state) => const InventoryUpdateView(),
            ),
            GoRoute(
              path: '/settings',
              builder: (context, state) => const SettingsView(),
            ),
          ],
        ),
      ],
    );
  }

  static int _getIndexFromLocation(String location) {
    if (location.startsWith('/dashboard')) return 0;
    if (location.startsWith('/inventory')) return 1;
    if (location.startsWith('/update')) return 2;
    if (location.startsWith('/settings')) return 3;
    return 0;
  }

  static String? _getLocationFromIndex(int index) {
    switch (index) {
      case 0:
        return '/dashboard';
      case 1:
        return '/inventory';
      case 2:
        return '/update';
      case 3:
        return '/settings';
    }
    return null;
  }
}
