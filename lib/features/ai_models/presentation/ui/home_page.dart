import 'package:ai_explorer/core/utils/app_colors.dart';
import 'package:ai_explorer/features/ai_models/presentation/bloc/ai_models/ai_models_bloc.dart';
import 'package:ai_explorer/features/ai_models/presentation/ui/widgets/model_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../locator.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AiModelsBloc>(
      create: (_) => locator.get<AiModelsBloc>()..add(FetchAllModelsEvent()),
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
        child: BlocListener<AiModelsBloc, AiModelsState>(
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
          child: BlocBuilder<AiModelsBloc, AiModelsState>(
            builder: (context, state) {
              return CustomScrollView(
                slivers: [
                  _buildAppBar(context),
                  SliverToBoxAdapter(child: _buildHero(context)),
                  SliverToBoxAdapter(
                      child: _buildCategoryChips(context, state)),
                  const SliverToBoxAdapter(child: SizedBox(height: 12)),
                  _buildBody(context, state),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                ],
              );
            },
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
            (context, index) => const _ShimmerCard(),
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

class _ShimmerCard extends StatefulWidget {
  const _ShimmerCard();

  @override
  State<_ShimmerCard> createState() => _ShimmerCardState();
}

class _ShimmerCardState extends State<_ShimmerCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final t = _c.value;
        return ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: ShaderMask(
            shaderCallback: (rect) {
              return LinearGradient(
                begin: Alignment(-1.0 + 2.0 * t, -0.2),
                end: Alignment(-0.2 + 2.0 * t, 0.2),
                colors: [
                  AppColors.shimmer.withValues(alpha: 0.65),
                  AppColors.shimmer.withValues(alpha: 0.25),
                  AppColors.shimmer.withValues(alpha: 0.65),
                ],
              ).createShader(rect);
            },
            blendMode: BlendMode.srcATop,
            child: Container(
              color: AppColors.surfaceCard,
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.shimmer,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 60,
                        height: 16,
                        decoration: BoxDecoration(
                          color: AppColors.shimmer,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 14,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.shimmer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 12,
                    width: 120,
                    decoration: BoxDecoration(
                      color: AppColors.shimmer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 12,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.shimmer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    height: 12,
                    width: 160,
                    decoration: BoxDecoration(
                      color: AppColors.shimmer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Container(
                        height: 22,
                        width: 90,
                        decoration: BoxDecoration(
                          color: AppColors.shimmer,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: 18,
                        width: 18,
                        decoration: BoxDecoration(
                          color: AppColors.shimmer,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

