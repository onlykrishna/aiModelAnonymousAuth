import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_explorer/core/utils/app_colors.dart';
import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/comparison/presentation/bloc/comparison/comparison_bloc.dart';

class ComparisonPage extends StatelessWidget {
  final List<AiModelModel> models;
  const ComparisonPage({super.key, required this.models});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBg,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBg,
        title: const Text(
          'Model Comparison',
          style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.read<ComparisonBloc>().add(ClearComparisonEvent());
              context.pop();
            },
            child: const Text('Clear all', style: TextStyle(color: Colors.redAccent)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildTableHeader(context),
            _buildComparisonTable(context),
            const SizedBox(height: 100), // Action row space
          ],
        ),
      ),
      bottomSheet: _buildActionRow(context),
    );
  }

  Widget _buildTableHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      color: AppColors.primaryBg,
      child: Row(
        children: [
          const SizedBox(width: 100), // Labels column offset
          ...models.map((model) {
            final hex = model.accentColorHex.replaceAll('#', '');
            final color = Color(int.tryParse('FF$hex', radix: 16) ?? 0xFF00E5FF);
            return Expanded(
              child: Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color.withValues(alpha: 0.15),
                      border: Border.all(color: color, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        model.name.characters.take(2).toString().toUpperCase(),
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    model.name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    model.company,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildComparisonTable(BuildContext context) {
    return Column(
      children: [
        _buildRow('Category', (m) => m.category),
        _buildRow('Release Date', (m) => m.releaseDate),
        _buildRow('Pricing', (m) => m.pricing, isAccent: true),
        _buildRow('API Endpoint', (m) => m.apiEndpoint),
        _buildIconRow('Is Popular', (m) => m.isPopular),
        _buildChipRow('Pros', (m) => m.pros, color: Colors.greenAccent),
        _buildChipRow('Cons', (m) => m.cons, color: Colors.redAccent),
        _buildRow('Use Cases', (m) => m.useCases.join(', ')),
        _buildHowItWorksRow('How It Works'),
      ],
    );
  }

  Widget _buildRow(String label, String Function(AiModelModel) extractor,
      {bool isAccent = false}) {
    return _BaseRow(
      label: label,
      cells: models.map((m) {
        final val = extractor(m);
        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              val,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isAccent ? AppColors.accentCyan : Colors.white,
                fontSize: 12,
                fontWeight: isAccent ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildIconRow(String label, bool Function(AiModelModel) extractor) {
    return _BaseRow(
      label: label,
      cells: models.map((m) {
        final val = extractor(m);
        return Center(
          child: Icon(
            val ? Icons.check_circle_rounded : Icons.cancel_rounded,
            color: val ? Colors.greenAccent : AppColors.textSecondary.withValues(alpha: 0.3),
            size: 18,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildChipRow(String label, List<String> Function(AiModelModel) extractor,
      {required Color color}) {
    return _BaseRow(
      label: label,
      cells: models.map((m) {
        final items = extractor(m);
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: items.take(3).map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 4),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: color.withValues(alpha: 0.2)),
                ),
                child: Text(
                  item,
                  style: TextStyle(color: color, fontSize: 9),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildHowItWorksRow(String label) {
    return _BaseRow(
      label: label,
      cells: models.map((m) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(
                m.howItWorks,
                maxLines: 3,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 10),
              ),
              const SizedBox(height: 4),
              GestureDetector(
                onTap: () {}, // Detail navigation handled in action row
                child: const Text(
                  'Read more',
                  style: TextStyle(
                    color: AppColors.accentPurple,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActionRow(BuildContext context) {
    return Container(
      color: AppColors.primaryBg,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const SizedBox(width: 100),
          ...models.map((m) {
            final hex = m.accentColorHex.replaceAll('#', '');
            final color = Color(int.tryParse('FF$hex', radix: 16) ?? 0xFF00E5FF);
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: OutlinedButton(
                  onPressed: () => context.push('/model/${m.id}', extra: m),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: color),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  child: const Text('Details', style: TextStyle(fontSize: 11)),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _BaseRow extends StatelessWidget {
  final String label;
  final List<Widget> cells;
  const _BaseRow({required this.label, required this.cells});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 100,
              padding: const EdgeInsets.all(12),
              color: AppColors.surfaceCard.withValues(alpha: 0.3),
              alignment: Alignment.centerLeft,
              child: Text(
                label,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
            ),
            ...cells.map((cell) => Expanded(child: cell)),
          ],
        ),
      ),
    );
  }
}
