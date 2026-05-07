class AppConstants {
  static const String appName = 'Salary & Expense Tracker';
  static const String appVersion = '1.0.0';

  // Default currency
  static const String defaultCurrency = 'EGP';
  static const String defaultCurrencySymbol = '£';

  // Default categories
  static const List<String> defaultCategories = [
    'Food',
    'Rent',
    'Transportation',
    'Subscriptions',
    'Shopping',
    'Utilities',
    'Healthcare',
    'Entertainment',
    'Education',
    'Misc',
  ];

  // Warm Charcoal + Copper palette
  static const int navyPrimary = 0xFF2C3339;
  static const int navySecondary = 0xFF3D4852;
  static const int navyLight = 0xFFF6F4F1;
  static const int customGreen = 0xFF5A9E6F;
  static const int customRed = 0xFFC4554D;
  static const int customGold = 0xFFC08552;

  // Default category colors (harmonized with warm palette)
  static const List<int> defaultCategoryColors = [
    0xFFC4554D, // Brick red
    0xFF5A9E6F, // Sage green
    0xFF2C3339, // Charcoal
    0xFFC08552, // Copper
    0xFF8B6DAF, // Muted purple
    0xFF5B8FA8, // Muted teal
    0xFFD4786B, // Soft coral
    0xFF6A7FDB, // Soft indigo
    0xFF4EA89B, // Jade
    0xFF7D8590, // Warm slate
  ];

  // Notification thresholds
  static const double defaultLowBalanceThreshold = 500.0; // EGP
  static const double defaultPercentageThreshold = 10.0; // 10%
  static const int defaultSalaryReminderDay = 1; // 1st of month

  // Date formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String displayDateFormat = 'MMM dd, yyyy';
  static const String monthYearFormat = 'MMMM yyyy';

  // Storage keys
  static const String settingsBoxName = 'settings';
  static const String expensesBoxName = 'expenses';
  static const String salariesBoxName = 'salaries';
  static const String categoriesBoxName = 'categories';

  // Animation durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 150);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 200);
  static const Duration longAnimationDuration = Duration(milliseconds: 300);
}
