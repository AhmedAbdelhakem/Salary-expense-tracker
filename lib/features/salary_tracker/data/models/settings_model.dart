import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';

part 'settings_model.g.dart';

@HiveType(typeId: 3)
class SettingsModel extends Equatable {
  @HiveField(0)
  final String currency;

  @HiveField(1)
  final String currencySymbol;

  @HiveField(2)
  final int salaryReminderDay;

  @HiveField(3)
  final double lowBalanceThreshold;

  @HiveField(4)
  final double percentageThreshold;

  @HiveField(5)
  final bool enableNotifications;

  @HiveField(6)
  final bool enableLowBalanceAlerts;

  @HiveField(7)
  final bool enableSalaryReminders;

  @HiveField(8)
  final bool isDarkMode;

  @HiveField(9)
  final DateTime createdAt;

  @HiveField(10)
  final DateTime updatedAt;

  @HiveField(11)
  final String userName;

  const SettingsModel({
    required this.currency,
    required this.currencySymbol,
    required this.salaryReminderDay,
    required this.lowBalanceThreshold,
    required this.percentageThreshold,
    required this.enableNotifications,
    required this.enableLowBalanceAlerts,
    required this.enableSalaryReminders,
    required this.isDarkMode,
    required this.createdAt,
    required this.updatedAt,
    this.userName = 'User',
  });

  factory SettingsModel.defaultSettings() {
    final now = DateTime.now();
    return SettingsModel(
      currency: 'EGP',
      currencySymbol: '£',
      salaryReminderDay: 1,
      lowBalanceThreshold: 500.0,
      percentageThreshold: 10.0,
      enableNotifications: true,
      enableLowBalanceAlerts: true,
      enableSalaryReminders: true,
      isDarkMode: false,
      userName: 'User',
      createdAt: now,
      updatedAt: now,
    );
  }

  SettingsModel copyWith({
    String? currency,
    String? currencySymbol,
    int? salaryReminderDay,
    double? lowBalanceThreshold,
    double? percentageThreshold,
    bool? enableNotifications,
    bool? enableLowBalanceAlerts,
    bool? enableSalaryReminders,
    bool? isDarkMode,
    String? userName,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SettingsModel(
      currency: currency ?? this.currency,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      salaryReminderDay: salaryReminderDay ?? this.salaryReminderDay,
      lowBalanceThreshold: lowBalanceThreshold ?? this.lowBalanceThreshold,
      percentageThreshold: percentageThreshold ?? this.percentageThreshold,
      enableNotifications: enableNotifications ?? this.enableNotifications,
      enableLowBalanceAlerts:
          enableLowBalanceAlerts ?? this.enableLowBalanceAlerts,
      enableSalaryReminders:
          enableSalaryReminders ?? this.enableSalaryReminders,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      userName: userName ?? this.userName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currency': currency,
      'currencySymbol': currencySymbol,
      'salaryReminderDay': salaryReminderDay,
      'lowBalanceThreshold': lowBalanceThreshold,
      'percentageThreshold': percentageThreshold,
      'enableNotifications': enableNotifications,
      'enableLowBalanceAlerts': enableLowBalanceAlerts,
      'enableSalaryReminders': enableSalaryReminders,
      'isDarkMode': isDarkMode,
      'userName': userName,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      currency: json['currency'],
      currencySymbol: json['currencySymbol'],
      salaryReminderDay: json['salaryReminderDay'],
      lowBalanceThreshold: json['lowBalanceThreshold'].toDouble(),
      percentageThreshold: json['percentageThreshold'].toDouble(),
      enableNotifications: json['enableNotifications'],
      enableLowBalanceAlerts: json['enableLowBalanceAlerts'],
      enableSalaryReminders: json['enableSalaryReminders'],
      isDarkMode: json['isDarkMode'],
      userName: json['userName'] ?? 'User',
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  @override
  List<Object?> get props => [
    currency,
    currencySymbol,
    salaryReminderDay,
    lowBalanceThreshold,
    percentageThreshold,
    enableNotifications,
    enableLowBalanceAlerts,
    enableSalaryReminders,
    isDarkMode,
    userName,
    createdAt,
    updatedAt,
  ];
}
