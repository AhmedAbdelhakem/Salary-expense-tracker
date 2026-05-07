import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class QuickActionsRow extends StatelessWidget {
  const QuickActionsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isExpanded = screenWidth > 600;
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionItem(context, 'Add Income', Icons.trending_up_rounded, isExpanded),
        _buildActionItem(context, 'Add Expense', Icons.receipt_long_outlined, isExpanded),
        _buildActionItem(context, 'Categories', Icons.grid_view_rounded, isExpanded),
        _buildActionItem(context, 'Reports', Icons.bar_chart_rounded, isExpanded),
      ],
    );
  }

  Widget _buildActionItem(BuildContext context, String title, IconData icon, bool isExpanded) {
    final iconContainerSize = isExpanded ? 56.0 : 48.0;
    final iconSize = isExpanded ? 24.0 : 20.0;
    final fontSize = isExpanded ? 13.0 : 11.0;

    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$title — Coming Soon')),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        width: isExpanded ? 80 : 72,
        child: Column(
          children: [
            Container(
              width: iconContainerSize,
              height: iconContainerSize,
              decoration: BoxDecoration(
                color: AppTheme.accentColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: AppTheme.accentColor,
                size: iconSize,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: fontSize,
                color: AppTheme.textSecondaryColor,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
