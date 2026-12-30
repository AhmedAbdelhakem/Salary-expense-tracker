import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:salary_expense_tracker/core/constants/app_constants.dart';
import 'package:salary_expense_tracker/features/salary_tracker/data/models/category_model.dart';
import 'package:salary_expense_tracker/features/salary_tracker/data/models/expense_model.dart';
import 'package:salary_expense_tracker/features/salary_tracker/data/models/salary_model.dart';
import 'package:salary_expense_tracker/features/salary_tracker/data/models/settings_model.dart';
import 'package:salary_expense_tracker/main.dart';

void main() {
  setUpAll(() {
    Hive.registerAdapter(ExpenseModelAdapter());
    Hive.registerAdapter(SalaryModelAdapter());
    Hive.registerAdapter(CategoryModelAdapter());
    Hive.registerAdapter(SettingsModelAdapter());
  });

  // Mirrors main()'s Hive adapters and boxes, opened in memory (bytes:) so no
  // disk path is needed. Does not run main(): NotificationService, path_provider
  // and SystemChrome are skipped, and main()'s literal box names are not checked.
  setUp(() async {
    await Hive.openBox<ExpenseModel>(AppConstants.expensesBoxName,
        bytes: Uint8List(0));
    await Hive.openBox<SalaryModel>(AppConstants.salariesBoxName,
        bytes: Uint8List(0));
    await Hive.openBox<CategoryModel>(AppConstants.categoriesBoxName,
        bytes: Uint8List(0));
    await Hive.openBox<SettingsModel>(AppConstants.settingsBoxName,
        bytes: Uint8List(0));
  });

  tearDown(() async {
    await Hive.close();
  });

  testWidgets('App loads to the home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(); // LoadInitialData is handled
    await tester.pump(); // HomePage rebuilds with the loaded state

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).title,
      AppConstants.appName,
    );
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });
}
