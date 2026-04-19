import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/utils/app_constants.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/routes/router.dart';
import '../../../core/network_manager/bloc/network/network_bloc.dart';
import '../../../features/auth/presentation/bloc/auth/auth_bloc.dart';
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
      ],
      child: MultiBlocListener(
        listeners: [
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
}

