import 'package:ai_explorer/core/utils/app_colors.dart';
import 'package:ai_explorer/core/widgets/favorite_button.dart';
import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/comparison/presentation/bloc/comparison/comparison_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

class ModelCard extends StatelessWidget {
  final AiModelModel model;
  final VoidCallback onTap;

  const ModelCard({super.key, required this.model, required this.onTap});

  Color get _accent {
    final hex = model.accentColorHex.replaceAll('#', '');
    final value = int.tryParse('FF$hex', radix: 16);
    return value == null ? AppColors.accentCyan : Color(value);
  }

  String get _initials {
    final parts = model.name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.take(2).toString();
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 390;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(14),
          border: Border(
            left: BorderSide(color: _accent, width: 4),
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      _accent.withValues(alpha: 0.16),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(compact ? 10 : 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Hero(
                        tag: 'model-avatar-${model.id}',
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _accent.withValues(alpha: 0.18),
                            border: Border.all(
                              color: _accent.withValues(alpha: 0.7),
                              width: 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              _initials,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: compact ? 12 : 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      FavoriteButton(modelId: model.id, size: 20),
                      const SizedBox(width: 8),
                      if (model.isPopular)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: compact ? 3 : 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFD54F).withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: const Color(0xFFFFD54F)
                                  .withValues(alpha: 0.45),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star_rounded,
                                  size: 14, color: Color(0xFFFFD54F)),
                              const SizedBox(width: 4),
                              Text(
                                'Popular',
                                style: TextStyle(
                                  fontSize: compact ? 10 : 11,
                                  color: const Color(0xFFFFD54F),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: compact ? 8 : 10),
                  Text(
                    model.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: compact ? 14 : 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        model.company,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: compact ? 11 : 12,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: compact ? 3 : 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.06),
                          ),
                        ),
                        child: Text(
                          model.category,
                          style: TextStyle(
                            fontSize: compact ? 9 : 10,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: compact ? 6 : 8),
                  Text(
                    model.tagline,
                    maxLines: compact ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: compact ? 11 : 12,
                      height: 1.25,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      BlocBuilder<ComparisonBloc, ComparisonState>(
                        builder: (context, state) {
                          final selected = state is ComparisonSelectionState
                              ? state.selectedModels
                              : state is ComparisonReadyState
                                  ? state.models
                                  : <AiModelModel>[];
                          final isSelected =
                              selected.any((m) => m.id == model.id);
                          final isFull = selected.length >= 3 && !isSelected;

                          return GestureDetector(
                            onTap: isFull
                                ? null
                                : () => context.read<ComparisonBloc>().add(
                                    ToggleModelForComparisonEvent(model)),
                            child: Opacity(
                              opacity: isFull ? 0.4 : 1.0,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: isSelected
                                            ? AppColors.accentPurple
                                            : AppColors.textSecondary
                                                .withValues(alpha: 0.5),
                                        width: 1.5,
                                      ),
                                      color: isSelected
                                          ? AppColors.accentPurple
                                          : Colors.transparent,
                                    ),
                                    child: Icon(
                                      Icons.check_rounded,
                                      size: 10,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.transparent,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'Compare',
                                    style: TextStyle(
                                      fontSize: compact ? 10 : 11,
                                      color: isSelected
                                          ? Colors.white
                                          : AppColors.textSecondary,
                                      fontWeight: isSelected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const Spacer(),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Details',
                            style: TextStyle(
                              fontSize: compact ? 10 : 11,
                              color: _accent,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(Icons.arrow_forward_rounded,
                              size: 14, color: _accent.withValues(alpha: 0.9)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

