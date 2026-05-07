import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/salary_bloc.dart';
import '../widgets/analytics_chart.dart';
import '../widgets/stats_period_tabs.dart';
import '../widgets/transaction_tile.dart';

class StatisticsPage extends StatelessWidget {
  final SalaryLoaded state;

  const StatisticsPage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isExpanded = screenWidth > 600;
    
    final padding = isExpanded ? 32.0 : 20.0;
    final balanceSize = isExpanded ? 36.0 : 28.0;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header — no back arrow (this is a tab, not a pushed page)
            Text(
              'Statistics',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 24),
            
            // Total Spending Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryColor.withValues(alpha: 0.12),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Expense',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        state.settings.currencySymbol,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.65),
                          fontSize: balanceSize * 0.55,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        state.totalExpenses.toStringAsFixed(2),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: balanceSize,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  if (state.totalIncome > 0) ...[
                    const SizedBox(height: 12),
                    // Real percentage: expense vs income
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${(state.totalExpenses / state.totalIncome * 100).toStringAsFixed(1)}% of income',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.75),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            Text(
              'Analytics',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            
            // Period tabs
            StatsPeriodTabs(
              selectedIndex: state.statsPeriodIndex,
              onTabSelected: (index) {
                context.read<SalaryBloc>().add(ChangeStatsPeriod(index));
              },
            ),
            
            const SizedBox(height: 24),
            
            // Chart
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: SizedBox(
                height: 200,
                child: AnalyticsChart(
                  dailyData: state.dailyExpenses,
                  currencySymbol: state.settings.currencySymbol,
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            Text(
              'Recent Expenses',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            
            if (state.expenses.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 32),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.bar_chart_rounded,
                      color: AppTheme.textSecondaryColor.withValues(alpha: 0.3),
                      size: 40,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No expenses this period',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textSecondaryColor,
                      ),
                    ),
                  ],
                ),
              )
            else
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Column(
                    children: state.expenses.take(5).map((expense) => TransactionTile(
                      expense: expense,
                      categories: state.categories,
                      currencySymbol: state.settings.currencySymbol,
                    )).toList(),
                  ),
                ),
              ),
              
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
