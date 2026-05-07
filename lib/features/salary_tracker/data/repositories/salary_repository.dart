import 'package:hive_flutter/hive_flutter.dart';
import '../models/expense_model.dart';
import '../models/salary_model.dart';
import '../models/category_model.dart';
import '../models/settings_model.dart';
import '../../../../core/constants/app_constants.dart';

class SalaryRepository {
  late Box<ExpenseModel> _expensesBox;
  late Box<SalaryModel> _salariesBox;
  late Box<CategoryModel> _categoriesBox;
  late Box<SettingsModel> _settingsBox;

  Future<void> initialize() async {
    try {
      _expensesBox = Hive.box<ExpenseModel>(AppConstants.expensesBoxName);
      _salariesBox = Hive.box<SalaryModel>(AppConstants.salariesBoxName);
      _categoriesBox = Hive.box<CategoryModel>(AppConstants.categoriesBoxName);
      _settingsBox = Hive.box<SettingsModel>(AppConstants.settingsBoxName);

      await _initializeDefaultData();
    } catch (e) {
      // Handle initialization error
      // debugPrint('Repository initialization error: $e');
    }
  }

  Future<void> _initializeDefaultData() async {
    // Initialize default categories if none exist
    if (_categoriesBox.isEmpty) {
      final defaultCategories = [
        CategoryModel.create(
          name: 'Food',
          color: 0xFFE57373,
          icon: 'restaurant',
        ),
        CategoryModel.create(name: 'Rent', color: 0xFF81C784, icon: 'home'),
        CategoryModel.create(
          name: 'Transportation',
          color: 0xFF64B5F6,
          icon: 'directions_car',
        ),
        CategoryModel.create(
          name: 'Subscriptions',
          color: 0xFFFFB74D,
          icon: 'subscriptions',
        ),
        CategoryModel.create(
          name: 'Shopping',
          color: 0xFFBA68C8,
          icon: 'shopping_cart',
        ),
        CategoryModel.create(
          name: 'Utilities',
          color: 0xFF4DB6AC,
          icon: 'lightbulb',
        ),
        CategoryModel.create(
          name: 'Healthcare',
          color: 0xFFFF8A65,
          icon: 'local_hospital',
        ),
        CategoryModel.create(
          name: 'Entertainment',
          color: 0xFF9575CD,
          icon: 'movie',
        ),
        CategoryModel.create(
          name: 'Education',
          color: 0xFF4FC3F7,
          icon: 'school',
        ),
        CategoryModel.create(
          name: 'Misc',
          color: 0xFF90A4AE,
          icon: 'more_horiz',
        ),
      ];

      for (final category in defaultCategories) {
        await _categoriesBox.put(category.id, category);
      }
    }

    // Initialize default settings if none exist
    if (_settingsBox.isEmpty) {
      final defaultSettings = SettingsModel.defaultSettings();
      await _settingsBox.put('default', defaultSettings);
    }
  }

  // Expense methods
  Future<List<ExpenseModel>> getAllExpenses() async {
    return _expensesBox.values.toList();
  }

  Future<List<ExpenseModel>> getExpensesByMonth(DateTime month) async {
    final startOfMonth = DateTime(month.year, month.month, 1);
    final endOfMonth = DateTime(month.year, month.month + 1, 0);

    return _expensesBox.values
        .where(
          (expense) =>
              expense.date.isAfter(
                startOfMonth.subtract(const Duration(days: 1)),
              ) &&
              expense.date.isBefore(endOfMonth.add(const Duration(days: 1))),
        )
        .toList();
  }

  Future<void> addExpense(ExpenseModel expense) async {
    await _expensesBox.put(expense.id, expense);
  }

  Future<void> updateExpense(ExpenseModel expense) async {
    await _expensesBox.put(expense.id, expense);
  }

  Future<void> deleteExpense(String id) async {
    await _expensesBox.delete(id);
  }

  // Salary methods
  Future<List<SalaryModel>> getAllSalaries() async {
    return _salariesBox.values.toList();
  }

  Future<SalaryModel?> getSalaryByMonth(DateTime month) async {
    final monthKey = '${month.year}-${month.month.toString().padLeft(2, '0')}';
    return _salariesBox.get(monthKey);
  }

  Future<void> addSalary(SalaryModel salary) async {
    await _salariesBox.put(salary.id, salary);
  }

  Future<void> updateSalary(SalaryModel salary) async {
    await _salariesBox.put(salary.id, salary);
  }

  Future<void> deleteSalary(String id) async {
    await _salariesBox.delete(id);
  }

  // Category methods
  Future<List<CategoryModel>> getAllCategories() async {
    return _categoriesBox.values.toList();
  }

  Future<void> addCategory(CategoryModel category) async {
    await _categoriesBox.put(category.id, category);
  }

  Future<void> updateCategory(CategoryModel category) async {
    await _categoriesBox.put(category.id, category);
  }

  Future<void> deleteCategory(String id) async {
    await _categoriesBox.delete(id);
  }

  // Settings methods
  Future<SettingsModel> getSettings() async {
    return _settingsBox.get('default') ?? SettingsModel.defaultSettings();
  }

  Future<void> updateSettings(SettingsModel settings) async {
    await _settingsBox.put('default', settings);
  }

  // Analytics methods
  Future<double> getTotalExpensesByMonth(DateTime month) async {
    final expenses = await getExpensesByMonth(month);
    double total = 0.0;
    for (final expense in expenses) {
      total += expense.amount;
    }
    return total;
  }

  Future<double> getTotalExpensesByCategory(
    String category,
    DateTime month,
  ) async {
    final expenses = await getExpensesByMonth(month);
    double total = 0.0;
    for (final expense in expenses) {
      if (expense.category == category) {
        total += expense.amount;
      }
    }
    return total;
  }

  Future<Map<String, double>> getExpensesByCategory(DateTime month) async {
    final expenses = await getExpensesByMonth(month);
    final Map<String, double> categoryTotals = {};

    for (final expense in expenses) {
      categoryTotals[expense.category] =
          (categoryTotals[expense.category] ?? 0.0) + expense.amount;
    }

    return categoryTotals;
  }

  Future<double> getRemainingBalance(DateTime month) async {
    // Get all salaries that apply to this month
    // Either exact month match OR recurring salary from a previous month
    final allSalaries = await getAllSalaries();
    double totalSalary = 0.0;
    
    for (final salary in allSalaries) {
      if (salary.month.year == month.year && salary.month.month == month.month) {
        totalSalary += salary.amount;
      } else if (salary.isRecurring && salary.month.isBefore(month)) {
        // Find if there's an explicit override for this month
        final hasOverride = allSalaries.any((s) => 
            s.month.year == month.year && s.month.month == month.month);
        
        if (!hasOverride) {
          totalSalary += salary.amount;
          break; // Only apply one recurring salary
        }
      }
    }

    if (totalSalary == 0.0) return 0.0;

    final totalExpenses = await getTotalExpensesByMonth(month);
    return totalSalary - totalExpenses;
  }

  Future<double> getAverageDailySpending(DateTime month) async {
    final expenses = await getExpensesByMonth(month);
    if (expenses.isEmpty) return 0.0;

    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final totalExpenses = expenses.fold(
      0.0,
      (sum, expense) => sum + expense.amount,
    );

    return totalExpenses / daysInMonth;
  }

  // --- New Methods for Analytics ---
  Future<double> getIncomeByMonth(DateTime month) async {
    final allSalaries = await getAllSalaries();
    double totalSalary = 0.0;
    
    for (final salary in allSalaries) {
      if (salary.month.year == month.year && salary.month.month == month.month) {
        totalSalary += salary.amount;
      } else if (salary.isRecurring && salary.month.isBefore(month)) {
        final hasOverride = allSalaries.any((s) => 
            s.month.year == month.year && s.month.month == month.month);
        if (!hasOverride) {
          totalSalary += salary.amount;
          break;
        }
      }
    }
    return totalSalary;
  }

  Future<Map<int, double>> getExpensesByDayOfWeek(DateTime month) async {
    final expenses = await getExpensesByMonth(month);
    
    // Initialize map with 0.0 for days 1-7 (Monday-Sunday)
    final Map<int, double> dailyTotals = {
      1: 0.0, 2: 0.0, 3: 0.0, 4: 0.0, 5: 0.0, 6: 0.0, 7: 0.0
    };

    for (final expense in expenses) {
      final weekday = expense.date.weekday;
      dailyTotals[weekday] = (dailyTotals[weekday] ?? 0.0) + expense.amount;
    }

    return dailyTotals;
  }

  Future<List<ExpenseModel>> searchExpenses(String query) async {
    final allExpenses = await getAllExpenses();
    return allExpenses
        .where(
          (expense) =>
              expense.note.toLowerCase().contains(query.toLowerCase()) ||
              expense.category.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }
}
