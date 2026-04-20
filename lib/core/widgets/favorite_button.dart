import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_explorer/core/utils/app_colors.dart';
import 'package:ai_explorer/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:ai_explorer/features/favorites/presentation/bloc/favorites/favorites_bloc.dart';

class FavoriteButton extends StatelessWidget {
  final String modelId;
  final double size;

  const FavoriteButton({
    super.key,
    required this.modelId,
    this.size = 24.0,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, state) {
        final isFav = state is FavoritesLoadedState
            ? state.favoriteIds.contains(modelId)
            : state is FavoritesToggleSuccessState
                ? state.updatedIds.contains(modelId)
                : false;

        return GestureDetector(
          onTap: () {
            final authState = context.read<AuthBloc>().state;
            final userId = authState is AuthAuthenticatedState
                ? authState.user.uid
                : null;
            if (userId != null) {
              context.read<FavoritesBloc>().add(
                    ToggleFavoriteEvent(userId, modelId),
                  );
            }
          },
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, anim) =>
                ScaleTransition(scale: anim, child: child),
            child: Icon(
              isFav ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              key: ValueKey(isFav),
              color: isFav ? AppColors.accentCyan : AppColors.textSecondary,
              size: size,
            ),
          ),
        );
      },
    );
  }
}
