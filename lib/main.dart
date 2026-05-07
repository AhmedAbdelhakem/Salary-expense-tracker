import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'core/services/notification_service.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'features/salary_tracker/presentation/pages/home_page.dart';
import 'features/salary_tracker/data/models/expense_model.dart';
import 'features/salary_tracker/data/models/salary_model.dart';
import 'features/salary_tracker/data/models/category_model.dart';
import 'features/salary_tracker/data/models/settings_model.dart';

import 'features/salary_tracker/presentation/bloc/salary_bloc.dart';
import 'features/salary_tracker/data/repositories/salary_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set system UI overlay style to match new theme
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  // Initialize notifications
  await NotificationService.initialize();

  // Initialize Hive
  final appDocumentDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocumentDir.path);

  // Register Hive adapters
  Hive.registerAdapter(ExpenseModelAdapter());
  Hive.registerAdapter(SalaryModelAdapter());
  Hive.registerAdapter(CategoryModelAdapter());
  Hive.registerAdapter(SettingsModelAdapter());

  // Open Hive boxes
  await Hive.openBox<ExpenseModel>('expenses');
  await Hive.openBox<SalaryModel>('salaries');
  await Hive.openBox<CategoryModel>('categories');
  await Hive.openBox<SettingsModel>('settings');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<SalaryRepository>(
          create: (context) => SalaryRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<SalaryBloc>(
            create: (context) =>
                SalaryBloc(repository: context.read<SalaryRepository>())
                  ..add(LoadInitialData()),
          ),
        ],
        child: MaterialApp(
          title: AppConstants.appName,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          home: const HomePage(),
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
