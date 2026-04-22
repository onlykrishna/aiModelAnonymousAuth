import 'package:ai_explorer/core/routes/route_pages.dart';
import 'package:go_router/go_router.dart';

GoRouter? _router;

GoRouter getRouter() {
  if (_router != null) return _router!;

  return _router = GoRouter(
    initialLocation: RoutePages.initialLocation(),
    debugLogDiagnostics: true,
    routes: [
      RoutePages.splashPage,
      RoutePages.homePage,
      RoutePages.modelDetailPage,
      RoutePages.favoritesPage,
      RoutePages.comparisonPage,
      RoutePages.notificationsPage,
    ],
  );
}
