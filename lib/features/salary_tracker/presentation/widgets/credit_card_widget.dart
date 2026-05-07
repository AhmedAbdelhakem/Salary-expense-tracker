import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class CreditCardWidget extends StatelessWidget {
  final double balance;
  final String currencySymbol;
  final String cardHolderName;
  final String maskNumber;
  final VoidCallback? onEditBalance;

  const CreditCardWidget({
    super.key,
    required this.balance,
    required this.currencySymbol,
    required this.cardHolderName,
    this.maskNumber = '',
    this.onEditBalance,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isExpanded = screenWidth > 600;
    final horizontalPad = isExpanded ? 28.0 : 24.0;
    final verticalPad = isExpanded ? 28.0 : 24.0;
    final balanceSize = isExpanded ? 40.0 : 32.0;
    final labelSize = isExpanded ? 14.0 : 13.0;
    final nameSize = isExpanded ? 15.0 : 13.0;

    final bool isNegative = balance < 0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: horizontalPad, vertical: verticalPad),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: label + edit
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Total Balance',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.65),
                  fontSize: labelSize,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.3,
                ),
              ),
              if (onEditBalance != null)
                GestureDetector(
                  onTap: onEditBalance,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.edit_outlined, color: Colors.white.withValues(alpha: 0.8), size: 14),
                        const SizedBox(width: 4),
                        Text(
                          'Edit',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),

          // Balance amount
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                currencySymbol,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: balanceSize * 0.55,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  balance.abs().toStringAsFixed(2),
                  style: TextStyle(
                    color: isNegative
                        ? const Color(0xFFFFAB91)
                        : Colors.white,
                    fontSize: balanceSize,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          if (isNegative) ...[
            const SizedBox(height: 4),
            Text(
              'Over budget',
              style: TextStyle(
                color: const Color(0xFFFFAB91),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],

          const SizedBox(height: 20),

          // Bottom: name + month indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                cardHolderName,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: nameSize,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'This Month',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.55),
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
