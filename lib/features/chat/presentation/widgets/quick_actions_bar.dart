import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class QuickActionsBar extends StatelessWidget {
  final Function(String) onActionSelected;

  const QuickActionsBar({
    super.key,
    required this.onActionSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          _buildActionChip(context, '🔍 ${l10n.explainCode}', l10n.explainCode),
          _buildActionChip(context, '🐛 ${l10n.findErrors}', l10n.findErrors),
          _buildActionChip(context, '📱 ${l10n.makeResponsive}', l10n.makeResponsive),
          _buildActionChip(context, '⚡ ${l10n.optimizePerformance}', l10n.optimizePerformance),
        ],
      ),
    );
  }

  Widget _buildActionChip(BuildContext context, String label, String prompt) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ActionChip(
        label: Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
        onPressed: () => onActionSelected(prompt),
        backgroundColor: theme.colorScheme.surface,
        side: BorderSide(color: theme.colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
