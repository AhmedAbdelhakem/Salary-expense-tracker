import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(initSettings);
    await requestPermissions();
  }

  static Future<void> requestPermissions() async {
    final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
        _notifications.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    await androidImplementation?.requestNotificationsPermission();
  }

  static Future<void> showLowBalanceNotification({
    required double remainingBalance,
    required String currency,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'low_balance_channel',
          'Low Balance Alerts',
          channelDescription: 'Notifications for low balance warnings',
          importance: Importance.high,
          priority: Priority.high,
          showWhen: true,
        );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      1,
      'Low Balance Alert',
      'Your remaining balance is ${remainingBalance.toStringAsFixed(2)} $currency. Please manage your expenses carefully.',
      details,
    );
  }

  static Future<void> showSalaryReminderNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'salary_reminder_channel',
          'Salary Reminders',
          channelDescription: 'Reminders to enter monthly salary',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          showWhen: true,
        );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      2,
      'Salary Reminder',
      'It\'s time to enter your monthly salary!',
      details,
    );
  }

  static Future<void> scheduleSalaryReminder({
    required int dayOfMonth,
    required int hour,
    required int minute,
  }) async {
    final now = DateTime.now();
    DateTime scheduledDate = DateTime(
      now.year,
      now.month,
      dayOfMonth,
      hour,
      minute,
    );

    // If the date has already passed this month, schedule for next month
    if (scheduledDate.isBefore(now)) {
      scheduledDate = DateTime(
        now.year,
        now.month + 1,
        dayOfMonth,
        hour,
        minute,
      );
    }

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'salary_reminder_channel',
          'Salary Reminders',
          channelDescription: 'Reminders to enter monthly salary',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          showWhen: true,
        );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.zonedSchedule(
      3,
      'Salary Reminder',
      'It\'s time to enter your monthly salary!',
      tz.TZDateTime.from(scheduledDate, tz.local),
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dayOfMonthAndTime,
    );
  }

  static Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  static Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  static Future<List<PendingNotificationRequest>>
  getPendingNotifications() async {
    return await _notifications.pendingNotificationRequests();
  }
}
