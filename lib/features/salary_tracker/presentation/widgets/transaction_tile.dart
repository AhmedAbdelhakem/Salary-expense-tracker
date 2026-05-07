import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/expense_model.dart';
import '../../data/models/category_model.dart';
import '../pages/expense_details_page.dart';

class TransactionTile extends StatelessWidget {
  final ExpenseModel expense;
  final List<CategoryModel> categories;
  final String currencySymbol;

  const TransactionTile({
    super.key,
    required this.expense,
    required this.categories,
    required this.currencySymbol,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isExpanded = screenWidth > 600;
    
    final iconSize = isExpanded ? 24.0 : 20.0;
    final containerSize = isExpanded ? 44.0 : 40.0;

    final category = categories.firstWhere(
      (c) => c.name == expense.category,
      orElse: () => CategoryModel.create(
        name: expense.category,
        color: 0xFF7D8590,
        icon: 'category',
      ),
    );

    final categoryColor = Color(category.color);

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ExpenseDetailsPage(
              expense: expense,
              categories: categories,
              currency: currencySymbol,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).dividerColor,
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          children: [
            // Category icon
            Container(
              width: containerSize,
              height: containerSize,
              decoration: BoxDecoration(
                color: categoryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getIconData(category.icon),
                color: categoryColor,
                size: iconSize,
              ),
            ),
            const SizedBox(width: 14),

            // Name + date
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    expense.note.isNotEmpty ? expense.note : category.name,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${category.name} • ${DateFormat('MMM dd').format(expense.date)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondaryColor,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            // Amount
            Text(
              '-$currencySymbol${expense.amount.toStringAsFixed(2)}',
              style: TextStyle(
                color: AppTheme.warningColor,
                fontWeight: FontWeight.w600,
                fontSize: isExpanded ? 16 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'restaurant': return Icons.restaurant_rounded;
      case 'home': return Icons.home_rounded;
      case 'directions_car': return Icons.directions_car_rounded;
      case 'subscriptions': return Icons.subscriptions_rounded;
      case 'shopping_cart': return Icons.shopping_cart_rounded;
      case 'lightbulb': return Icons.lightbulb_rounded;
      case 'local_hospital': return Icons.local_hospital_rounded;
      case 'movie': return Icons.movie_rounded;
      case 'school': return Icons.school_rounded;
      case 'more_horiz': return Icons.more_horiz_rounded;
      default: return Icons.category_rounded;
    }
  }
}
