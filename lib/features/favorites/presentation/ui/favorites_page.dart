import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_explorer/core/utils/app_colors.dart';
import 'package:ai_explorer/core/widgets/shimmer_widgets.dart';
import 'package:ai_explorer/features/ai_models/presentation/bloc/ai_models/ai_models_bloc.dart';
import 'package:ai_explorer/features/ai_models/presentation/ui/widgets/model_card.dart';
import 'package:ai_explorer/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:ai_explorer/features/favorites/presentation/bloc/favorites/favorites_bloc.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticatedState) {
      context.read<FavoritesBloc>().add(LoadFavoritesEvent(authState.user.uid));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBg,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBg,
        elevation: 0,
        title: const Text(
          'Bookmarks',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, favState) {
          if (favState is FavoritesLoadingState) {
            return const ShimmerGrid();
          }

          if (favState is FavoritesErrorState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.redAccent, size: 48),
                  const SizedBox(height: 16),
                  Text(
                    favState.message,
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      final authState = context.read<AuthBloc>().state;
                      if (authState is AuthAuthenticatedState) {
                        context
                            .read<FavoritesBloc>()
                            .add(LoadFavoritesEvent(authState.user.uid));
                      }
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final List<String> favoriteIds = favState is FavoritesLoadedState
              ? favState.favoriteIds
              : favState is FavoritesToggleSuccessState
                  ? favState.updatedIds
                  : [];

          if (favoriteIds.isEmpty) {
            return const _EmptyFavoritesView();
          }

          return BlocBuilder<AiModelsBloc, AiModelsState>(
            builder: (context, aiState) {
              if (aiState is AiModelsLoadedState) {
                final favorites = aiState.models
                    .where((model) => favoriteIds.contains(model.id))
                    .toList();

                if (favorites.isEmpty && favoriteIds.isNotEmpty) {
                    // This might happen if AI models aren't loaded or id mismatch
                    return const Center(child: CircularProgressIndicator());
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                      child: Text(
                        '${favorites.length} saved models',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.78,
                        ),
                        itemCount: favorites.length,
                        itemBuilder: (context, index) {
                          final model = favorites[index];
                          return ModelCard(
                            model: model,
                            onTap: () => context.push('/model/${model.id}', extra: model),
                          );
                        },
                      ),
                    ),
                  ],
                );
              }
              return const ShimmerGrid();
            },
          );
        },
      ),
    );
  }
}

class _EmptyFavoritesView extends StatelessWidget {
  const _EmptyFavoritesView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.accentCyan.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.bookmark_border_rounded,
              color: AppColors.accentCyan,
              size: 64,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'No bookmarks yet',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 48),
            child: Text(
              'Tap the bookmark icon on any model to save it for later.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
