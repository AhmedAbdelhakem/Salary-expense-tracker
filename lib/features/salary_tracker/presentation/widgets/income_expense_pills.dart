import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class IncomeExpensePills extends StatelessWidget {
  final double income;
  final double expense;
  final String currencySymbol;

  const IncomeExpensePills({
    super.key,
    required this.income,
    required this.expense,
    required this.currencySymbol,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isExpanded = screenWidth > 600;
    
    return Row(
      children: [
        Expanded(
          child: _buildPill(
            context,
            'Income',
            income,
            currencySymbol,
            AppTheme.successColor,
            Icons.south_west_rounded,
            isExpanded,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildPill(
            context,
            'Expense',
            expense,
            currencySymbol,
            AppTheme.warningColor,
            Icons.north_east_rounded,
            isExpanded,
          ),
        ),
      ],
    );
  }

  Widget _buildPill(
    BuildContext context,
    String title,
    double amount,
    String currency,
    Color color,
    IconData icon,
    bool isExpanded,
  ) {
    final padding = isExpanded
        ? const EdgeInsets.symmetric(horizontal: 20, vertical: 16)
        : const EdgeInsets.symmetric(horizontal: 16, vertical: 14);

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondaryColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$currency${amount.toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
