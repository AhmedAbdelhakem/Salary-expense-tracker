import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/salary_bloc.dart';
import '../widgets/transaction_tile.dart';
import 'dashboard_page.dart';
import 'statistics_page.dart';
import 'settings_page.dart';
import 'add_expense_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SalaryBloc, SalaryState>(
      builder: (context, state) {
        if (state is SalaryInitial || state is SalaryLoading) {
          return Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            body: Center(
              child: CircularProgressIndicator(
                color: AppTheme.accentColor,
                strokeWidth: 2.5,
              ),
            ),
          );
        }

        if (state is SalaryLoaded) {
          return Scaffold(
            body: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              switchInCurve: Curves.easeOutQuart,
              switchOutCurve: Curves.easeInQuart,
              child: _buildBody(state.currentTabIndex, state),
            ),
            bottomNavigationBar: _buildBottomNav(context, state),
            floatingActionButton: state.currentTabIndex == 1
                ? FloatingActionButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddExpensePage(),
                        ),
                      );
                    },
                    child: const Icon(Icons.add_rounded),
                  )
                : null,
          );
        }

        if (state is SalaryError) {
          return Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.error_outline_rounded, color: AppTheme.warningColor, size: 48),
                    const SizedBox(height: 16),
                    Text(
                      'Something went wrong',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.message,
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildBottomNav(BuildContext context, SalaryLoaded state) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: state.currentTabIndex,
        onTap: (index) {
          context.read<SalaryBloc>().add(ChangeTab(index));
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long_rounded),
            label: 'Expenses',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            activeIcon: Icon(Icons.bar_chart_rounded),
            label: 'Statistics',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildBody(int tabIndex, SalaryLoaded state) {
    switch (tabIndex) {
      case 0:
        return DashboardPage(key: const ValueKey('dashboard'), state: state);
      case 1:
        return _ExpensesPage(key: const ValueKey('expenses'), state: state);
      case 2:
        return StatisticsPage(key: const ValueKey('statistics'), state: state);
      case 3:
        return const SettingsPage(key: ValueKey('settings'));
      default:
        return DashboardPage(key: const ValueKey('dashboard'), state: state);
    }
  }
}

class _ExpensesPage extends StatelessWidget {
  final SalaryLoaded state;
  const _ExpensesPage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isExpanded = screenWidth > 600;
    final padding = isExpanded ? 32.0 : 20.0;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(padding, padding, padding, 0),
            child: Text(
              'Expenses',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: padding),
            child: Text(
              '${state.expenses.length} transactions this month',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: state.expenses.isEmpty
                ? _buildEmptyState(context)
                : ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: padding),
                    itemCount: state.expenses.length,
                    itemBuilder: (context, index) {
                      final expense = state.expenses[index];
                      return TransactionTile(
                        expense: expense,
                        categories: state.categories,
                        currencySymbol: state.settings.currencySymbol,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppTheme.accentColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.receipt_long_outlined,
                color: AppTheme.accentColor.withValues(alpha: 0.5),
                size: 32,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'No expenses this month',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the + button to add your first expense',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
