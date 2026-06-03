import 'package:flutter/material.dart';

class QuickActionsBar extends StatelessWidget {
  final Function(String) onActionSelected;

  const QuickActionsBar({
    super.key,
    required this.onActionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          _buildActionChip(context, '🔍 Jelaskan', 'Jelaskan kode di atas secara detail.'),
          _buildActionChip(context, '🐛 Cari error', 'Temukan dan perbaiki error di kode ini.'),
          _buildActionChip(context, '📱 Responsif', 'Buat kode ini lebih responsif untuk mobile.'),
          _buildActionChip(context, '⚡ Optimalkan', 'Optimalkan kode ini agar lebih efisien.'),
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
