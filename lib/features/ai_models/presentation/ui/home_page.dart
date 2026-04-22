import 'package:ai_explorer/core/utils/app_colors.dart';
import 'package:ai_explorer/core/widgets/comparison_bar.dart';
import 'package:ai_explorer/features/comparison/presentation/bloc/comparison/comparison_bloc.dart';
import 'package:ai_explorer/core/routes/route_names.dart';
import 'package:ai_explorer/core/widgets/shimmer_widgets.dart';
import 'package:ai_explorer/features/ai_models/presentation/bloc/ai_models/ai_models_bloc.dart';
import 'package:ai_explorer/features/ai_models/presentation/ui/widgets/model_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../locator.dart';
import '../../../notifications/presentation/bloc/notifications/notifications_bloc.dart';
import '../../../notifications/presentation/bloc/notifications/notifications_state.dart';
import '../../../news/presentation/bloc/news/news_bloc.dart';
import '../../../news/presentation/ui/news_widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NewsBloc>(
      create: (_) => locator.get<NewsBloc>()..add(const FetchNewsEvent()),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> with SingleTickerProviderStateMixin {
  static const _categories = <String>[
    'All',
    'LLM',
    'Multimodal LLM',
    'Image Generation',
    'Speech-to-Text',
    'Video Generation',
    'Open Source LLM',
    'Small LLM',
  ];

  late final AnimationController _controller;
  bool _searching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBg,
      body: SafeArea(
        child: MultiBlocListener(
          listeners: [
            BlocListener<AiModelsBloc, AiModelsState>(
              listener: (context, state) {
                if (state is AiModelsErrorState) {
                  final snack = SnackBar(
                    backgroundColor: Colors.redAccent,
                    content: Text(
                      state.message,
                      style: const TextStyle(color: Colors.white),
                    ),
                    action: SnackBarAction(
                      label: 'Retry',
                      textColor: Colors.white,
                      onPressed: () =>
                          context.read<AiModelsBloc>().add(FetchAllModelsEvent()),
                    ),
                  );
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(snack);
                }
              },
            ),
            BlocListener<ComparisonBloc, ComparisonState>(
              listener: (context, state) {
                if (state is ComparisonReadyState) {
                  context.push(RouteNames.comparison, extra: state.models);
                }
              },
            ),
          ],
          child: Stack(
            children: [
              BlocBuilder<AiModelsBloc, AiModelsState>(
                builder: (context, state) {
                  return CustomScrollView(
                    slivers: [
                      _buildAppBar(context),
                      SliverToBoxAdapter(child: _buildHero(context)),
                      const SliverToBoxAdapter(child: NewsSection()),
                      const SliverToBoxAdapter(child: SizedBox(height: 16)),
                      SliverToBoxAdapter(
                          child: _buildCategoryChips(context, state)),
                      const SliverToBoxAdapter(child: SizedBox(height: 12)),
                      _buildBody(context, state),
                      const SliverToBoxAdapter(child: SizedBox(height: 100)), // Bottom spacing
                    ],
                  );
                },
              ),
              const Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: ComparisonBar(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  SliverAppBar _buildAppBar(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      toolbarHeight: 72,
      backgroundColor: AppColors.primaryBg.withValues(alpha: 0.92),
      elevation: 0,
      titleSpacing: 16,
      title: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: _searching ? _buildSearchField(context) : _buildAppTitle(),
      ),
      actions: [
        BlocBuilder<NotificationsBloc, NotificationsState>(
          builder: (context, state) {
            int unreadCount = 0;
            if (state is NotificationsReadyState) {
              unreadCount = state.history.where((n) => !n.isRead).length;
            }
            return Stack(
              children: [
                IconButton(
                  tooltip: 'Notifications',
                  onPressed: () => context.push(RouteNames.notifications),
                  icon: const Icon(Icons.notifications_outlined),
                ),
                if (unreadCount > 0)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        unreadCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        IconButton(
          tooltip: 'Bookmarks',
          onPressed: () => context.push(RouteNames.favorites),
          icon: const Icon(Icons.bookmarks_rounded),
        ),
        IconButton(
          tooltip: _searching ? 'Close search' : 'Search',
          onPressed: () {
            setState(() => _searching = !_searching);
            if (!_searching) {
              _searchController.clear();
              context.read<AiModelsBloc>().add(SearchModelsEvent(''));
            }
          },
          icon: Icon(_searching ? Icons.close_rounded : Icons.search_rounded),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildAppTitle() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShaderMask(
          shaderCallback: (rect) => const LinearGradient(
            colors: [AppColors.accentCyan, AppColors.accentPurple],
          ).createShader(rect),
          child: const Text(
            'AI Explorer',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 2),
        const Text(
          'Discover · Compare · Implement',
          style: TextStyle(
            fontSize: 11,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return SizedBox(
      height: 40,
      child: TextField(
        controller: _searchController,
        autofocus: true,
        onChanged: (v) => context.read<AiModelsBloc>().add(SearchModelsEvent(v)),
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          hintText: 'Search models, company, category...',
          hintStyle: const TextStyle(color: AppColors.textSecondary),
          filled: true,
          fillColor: AppColors.surfaceCard,
          prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textSecondary),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.accentCyan, width: 1),
          ),
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primaryBg,
              AppColors.accentPurple.withValues(alpha: 0.30),
            ],
          ),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Explore the World of AI Models',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                height: 1.15,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'From language models to image generators — learn how they work, compare, and implement',
              style: TextStyle(
                fontSize: 13,
                height: 1.35,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _StatChip(label: '12 Models'),
                _StatChip(label: '5+ Categories'),
                _StatChip(label: 'Always Updated'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChips(BuildContext context, AiModelsState state) {
    final String active = (state is AiModelsLoadedState && state.activeCategory != null)
        ? state.activeCategory!
        : 'All';

    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final label = _categories[i];
          final selected = label == active;
          return GestureDetector(
            onTap: () {
              final category = label == 'All' ? null : label;
              context.read<AiModelsBloc>().add(FilterModelsByCategoryEvent(category));
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: selected
                      ? Colors.transparent
                      : Colors.white.withValues(alpha: 0.10),
                ),
                gradient: selected
                    ? const LinearGradient(
                        colors: [AppColors.accentCyan, AppColors.accentPurple],
                      )
                    : null,
                color: selected ? null : AppColors.surfaceCard,
              ),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : AppColors.textSecondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  SliverPadding _buildBody(BuildContext context, AiModelsState state) {
    final width = MediaQuery.sizeOf(context).width;
    final gridDelegate = _gridDelegate(width);

    if (state is AiModelsLoadingState || state is AiModelsInitial) {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (context, index) => const ShimmerCard(),
            childCount: 6,
          ),
          gridDelegate: gridDelegate,
        ),
      );
    }

    if (state is AiModelsErrorState) {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 40),
            child: Center(
              child: Column(
                children: [
                  const Icon(Icons.error_outline_rounded,
                      color: Colors.redAccent, size: 40),
                  const SizedBox(height: 10),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () => context
                        .read<AiModelsBloc>()
                        .add(FetchAllModelsEvent()),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentCyan,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (state is AiModelsEmptyState) {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 50),
            child: Center(
              child: Column(
                children: [
                  const Text('📭', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 10),
                  const Text(
                    'No models available',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final loaded = state as AiModelsLoadedState;
    if (loaded.filtered.isEmpty) {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 50),
            child: Center(
              child: Column(
                children: [
                  const Text('🤖', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 10),
                  const Text(
                    'No models found',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Try a different category or search term',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton(
                    onPressed: () {
                      context
                          .read<AiModelsBloc>()
                          .add(FilterModelsByCategoryEvent(null));
                      context.read<AiModelsBloc>().add(SearchModelsEvent(''));
                      setState(() {
                        _searching = false;
                        _searchController.clear();
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: BorderSide(color: Colors.white.withValues(alpha: 0.14)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Clear filter'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final model = loaded.filtered[index];
            final start = (index * 0.08).clamp(0.0, 0.9);
            final anim = CurvedAnimation(
              parent: _controller,
              curve: Interval(start, 1.0, curve: Curves.easeOutCubic),
            );

            return FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.10),
                  end: Offset.zero,
                ).animate(anim),
                child: ModelCard(
                  model: model,
                  onTap: () => context.push(
                    '/model/${model.id}',
                    extra: model,
                  ),
                ),
              ),
            );
          },
          childCount: loaded.filtered.length,
        ),
        gridDelegate: gridDelegate,
      ),
    );
  }

  SliverGridDelegateWithFixedCrossAxisCount _gridDelegate(double width) {
    final compact = width < 390;
    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: compact ? 1 : 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: compact ? 1.8 : 0.78,
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  const _StatChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}


