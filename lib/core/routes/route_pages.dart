import 'package:ai_explorer/core/routes/route_names.dart';
import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/ai_models/presentation/ui/home_page.dart';
import 'package:ai_explorer/features/ai_models/presentation/ui/model_detail_page.dart';
import 'package:ai_explorer/features/favorites/presentation/ui/favorites_page.dart';
import 'package:ai_explorer/features/comparison/presentation/ui/comparison_page.dart';
import 'package:ai_explorer/features/comparison/presentation/bloc/comparison/comparison_bloc.dart';
import 'package:ai_explorer/features/auth/presentation/ui/splash_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../locator.dart';
import 'package:ai_explorer/features/favorites/presentation/bloc/favorites/favorites_bloc.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_explorer/features/notifications/presentation/ui/notifications_page.dart';

class RoutePages {
  static String initialLocation() => RouteNames.splash;

  static final splashPage = GoRoute(
    path: RouteNames.splash,
    pageBuilder: (context, state) =>
        const NoTransitionPage(child: SplashPage()),
  );

  static final homePage = GoRoute(
    path: RouteNames.home,
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const HomePage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    ),
  );

  static final modelDetailPage = GoRoute(
    path: RouteNames.modelDetail,
    pageBuilder: (context, state) {
      final id = state.pathParameters['id'] ?? '';
      final initial =
          state.extra is AiModelModel ? state.extra as AiModelModel : null;
      return CustomTransitionPage(
        key: state.pageKey,
        child: ModelDetailPage(modelId: id, initialModel: initial),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final offsetTween = Tween<Offset>(
            begin: const Offset(0, 0.10),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOutCubic));
          return SlideTransition(
            position: animation.drive(offsetTween),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
      );
    },
  );

  static final favoritesPage = GoRoute(
    path: RouteNames.favorites,
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const FavoritesPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final offsetTween = Tween<Offset>(
          begin: const Offset(0, 0.10),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic));
        return SlideTransition(
          position: animation.drive(offsetTween),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
    ),
  );

  static final comparisonPage = GoRoute(
    path: RouteNames.comparison,
    pageBuilder: (context, state) {
      final models = state.extra as List<AiModelModel>;
      return CustomTransitionPage(
        key: state.pageKey,
        child: ComparisonPage(models: models),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final offsetTween = Tween<Offset>(
            begin: const Offset(0, 0.10),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOutCubic));
          return SlideTransition(
            position: animation.drive(offsetTween),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
      );
    },
  );

  static final notificationsPage = GoRoute(
    path: RouteNames.notifications,
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: const NotificationsPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final offsetTween = Tween<Offset>(
          begin: const Offset(0, 0.10),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic));
        return SlideTransition(
          position: animation.drive(offsetTween),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
    ),
  );
}

