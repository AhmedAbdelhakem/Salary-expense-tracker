import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/salary_bloc.dart';
import '../widgets/credit_card_widget.dart';
import '../widgets/income_expense_pills.dart';
import '../widgets/quick_actions_row.dart';
import '../widgets/transaction_tile.dart';

class DashboardPage extends StatelessWidget {
  final SalaryLoaded state;

  const DashboardPage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isExpanded = screenWidth > 600;
    final padding = isExpanded ? 32.0 : 20.0;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            _buildHeader(context, isExpanded),
            const SizedBox(height: 28),
            
            // Balance Card
            CreditCardWidget(
              balance: state.remainingBalance,
              currencySymbol: state.settings.currencySymbol,
              cardHolderName: state.settings.userName,
              onEditBalance: () => _showEditBalanceDialog(context),
            ),
            
            const SizedBox(height: 20),
            
            // Income/Expense Pills
            IncomeExpensePills(
              income: state.totalIncome,
              expense: state.totalExpenses,
              currencySymbol: state.settings.currencySymbol,
            ),
            
            const SizedBox(height: 28),
            
            // Quick Actions
            const QuickActionsRow(),
            
            const SizedBox(height: 32),
            
            // Recent Transactions Header
            _buildTransactionsHeader(context, isExpanded),
            
            const SizedBox(height: 12),
            
            // Transactions List
            _buildTransactionsList(context),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isExpanded) {
    final titleFontSize = isExpanded ? 22.0 : 18.0;
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    state.settings.userName.isNotEmpty
                        ? state.settings.userName[0].toUpperCase()
                        : 'U',
                    style: TextStyle(
                      color: AppTheme.accentColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back,',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondaryColor,
                      ),
                    ),
                    Text(
                      state.settings.userName,
                      style: TextStyle(
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimaryColor,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.dividerColor),
          ),
          child: Icon(
            Icons.notifications_none_rounded,
            color: AppTheme.textSecondaryColor,
            size: 20,
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionsHeader(BuildContext context, bool isExpanded) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Latest Transactions',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        TextButton(
          onPressed: () {
            context.read<SalaryBloc>().add(const ChangeTab(1));
          },
          child: const Text('See All'),
        ),
      ],
    );
  }

  Widget _buildTransactionsList(BuildContext context) {
    if (state.expenses.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.dividerColor.withValues(alpha: 0.5)),
        ),
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppTheme.accentColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                Icons.receipt_long_outlined,
                color: AppTheme.accentColor.withValues(alpha: 0.6),
                size: 28,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'No transactions yet',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.textPrimaryColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Start tracking your expenses to see them here',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textSecondaryColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return Container(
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
    );
  }

  Future<void> _showEditBalanceDialog(BuildContext context) async {
    final TextEditingController controller = TextEditingController(text: state.remainingBalance.toStringAsFixed(2));
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Total Balance'),
          content: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'New Balance',
              prefixText: state.settings.currencySymbol,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final newBalance = double.tryParse(controller.text);
                if (newBalance != null) {
                  context.read<SalaryBloc>().add(UpdateBalance(newBalance));
                  Navigator.pop(context);
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
