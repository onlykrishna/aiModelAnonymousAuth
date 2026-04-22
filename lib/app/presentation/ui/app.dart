import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/utils/app_constants.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/routes/router.dart';
import '../../../core/network_manager/bloc/network/network_bloc.dart';
import '../../../features/auth/presentation/bloc/auth/auth_bloc.dart';
import '../../../features/favorites/presentation/bloc/favorites/favorites_bloc.dart';
import '../../../features/comparison/presentation/bloc/comparison/comparison_bloc.dart';
import '../../../features/ai_models/presentation/bloc/ai_models/ai_models_bloc.dart';
import '../../../features/notifications/presentation/bloc/notifications/notifications_bloc.dart';
import '../../../features/notifications/presentation/bloc/notifications/notifications_event.dart';
import '../../../features/notifications/presentation/bloc/notifications/notifications_state.dart';
import '../../../features/notifications/presentation/bloc/deep_link/deep_link_bloc.dart';
import '../../../locator.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = getRouter();
    final messengerKey = GlobalKey<ScaffoldMessengerState>();

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => locator.get<AuthBloc>(),
        ),
        BlocProvider<NetworkBloc>(
          create: (_) => NetworkBloc()..add(NetworkObserveEvent()),
        ),
        BlocProvider<FavoritesBloc>(
          create: (_) => locator.get<FavoritesBloc>(),
        ),
        BlocProvider<ComparisonBloc>(
          create: (_) => locator.get<ComparisonBloc>(),
        ),
        BlocProvider<AiModelsBloc>(
          create: (_) => locator.get<AiModelsBloc>()..add(FetchAllModelsEvent()),
        ),
        BlocProvider<NotificationsBloc>(
          create: (_) => locator.get<NotificationsBloc>(),
        ),
        BlocProvider<DeepLinkBloc>(
          create: (_) => locator.get<DeepLinkBloc>()..add(InitDeepLinksEvent()),
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<DeepLinkBloc, DeepLinkState>(
            listener: (context, state) {
              if (state is NavigateToModelDetailState) {
                router.push('/model/${state.modelId}');
              }
            },
          ),
          BlocListener<NotificationsBloc, NotificationsState>(
            listener: (context, state) {
              if (state is NotificationArrivedState) {
                _showInAppNotification(context, state.notification);
              }
            },
          ),
          BlocListener<NetworkBloc, NetworkState>(
            listener: (context, state) {
              if (state is NetworkDisconnectedState) {
                messengerKey.currentState?.showMaterialBanner(
                  MaterialBanner(
                    backgroundColor: const Color(0xFF2A1F00),
                    content: const Text(
                      '⚠️ No internet connection',
                      style: TextStyle(
                        color: Color(0xFFFFD54F),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            messengerKey.currentState?.hideCurrentMaterialBanner(),
                        child: const Text('Dismiss'),
                      ),
                    ],
                  ),
                );
              } else if (state is NetworkConnectedState) {
                messengerKey.currentState?.hideCurrentMaterialBanner();
              }
            },
          ),
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthAuthenticatedState) {
                context
                    .read<FavoritesBloc>()
                    .add(LoadFavoritesEvent(state.user.uid));
                context
                    .read<NotificationsBloc>()
                    .add(const InitializeNotificationsEvent());
              }
            },
          ),
        ],
        child: MaterialApp.router(
          scaffoldMessengerKey: messengerKey,
          debugShowCheckedModeBanner: false,
          title: AppConstants.appName,
          routerConfig: router,
          theme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: AppColors.primaryBg,
            cardColor: AppColors.surfaceCard,
            colorScheme: const ColorScheme.dark(
              primary: AppColors.accentCyan,
              secondary: AppColors.accentPurple,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.primaryBg,
              elevation: 0,
            ),
            chipTheme: const ChipThemeData(
              backgroundColor: AppColors.surfaceCard,
              selectedColor: AppColors.accentCyan,
              labelStyle: TextStyle(color: AppColors.textSecondary),
              secondaryLabelStyle: TextStyle(color: Colors.white),
              shape: StadiumBorder(
                side: BorderSide(color: Colors.white24),
              ),
            ),
            textTheme: GoogleFonts.interTextTheme(
              ThemeData(brightness: Brightness.dark).textTheme,
            ),
          ),
        ),
      ),
    );
  }

  void _showInAppNotification(BuildContext context, dynamic notification) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 10,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: -100.0, end: 0.0),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOutBack,
            builder: (context, value, child) {
              return Transform.translate(
                offset: Offset(0, value),
                child: child,
              );
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceCard,
                borderRadius: BorderRadius.circular(16),
                border: const Border(
                  left: BorderSide(color: AppColors.accentCyan, width: 4),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: InkWell(
                onTap: () {
                  entry.remove();
                  if (notification.modelId != null) {
                    context.push('/model_detail/${notification.modelId}');
                  }
                },
                child: Row(
                  children: [
                    const Icon(Icons.notifications_active,
                        color: AppColors.accentCyan),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notification.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          Text(
                            notification.body,
                            style: const TextStyle(
                                color: AppColors.textSecondary, fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () => entry.remove(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(entry);
    Future.delayed(const Duration(seconds: 4), () {
      if (entry.mounted) entry.remove();
    });
  }
}

