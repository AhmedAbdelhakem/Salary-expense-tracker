import 'package:flutter_test/flutter_test.dart';
import 'package:salary_expense_tracker/main.dart';
import 'package:salary_expense_tracker/features/salary_tracker/data/models/expense_model.dart';
import 'package:salary_expense_tracker/features/salary_tracker/data/models/salary_model.dart';
import 'package:salary_expense_tracker/features/salary_tracker/data/models/category_model.dart';
import 'package:salary_expense_tracker/features/salary_tracker/data/models/settings_model.dart';

void main() {
  group('Salary & Expense Tracker Tests', () {
    test('ExpenseModel creation', () {
      final expense = ExpenseModel.create(
        amount: 100.0,
        category: 'Food',
        date: DateTime(2024, 1, 1),
        note: 'Lunch',
      );

      expect(expense.amount, 100.0);
      expect(expense.category, 'Food');
      expect(expense.note, 'Lunch');
      expect(expense.id, isNotEmpty);
    });

    test('SalaryModel creation', () {
      final salary = SalaryModel.create(
        amount: 5000.0,
        month: DateTime(2024, 1, 1),
        isRecurring: true,
      );

      expect(salary.amount, 5000.0);
      expect(salary.isRecurring, true);
      expect(salary.id, '2024-01');
    });

    test('CategoryModel creation', () {
      final category = CategoryModel.create(
        name: 'Transportation',
        color: 0xFF64B5F6,
        icon: 'directions_car',
      );

      expect(category.name, 'Transportation');
      expect(category.color, 0xFF64B5F6);
      expect(category.id, 'transportation');
    });

    test('SettingsModel default settings', () {
      final settings = SettingsModel.defaultSettings();

      expect(settings.currency, 'EGP');
      expect(settings.currencySymbol, '£');
      expect(settings.lowBalanceThreshold, 500.0);
      expect(settings.percentageThreshold, 10.0);
      expect(settings.enableNotifications, true);
    });

    test('App can be created', () {
      expect(() => const MyApp(), returnsNormally);
    });
  });
}
