import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/expense_model.dart';
import '../../data/models/salary_model.dart';
import '../../data/models/category_model.dart';
import '../../data/models/settings_model.dart';
import '../../data/repositories/salary_repository.dart';
import '../../../../core/services/notification_service.dart';

// Events
abstract class SalaryEvent extends Equatable {
  const SalaryEvent();

  @override
  List<Object?> get props => [];
}

class LoadInitialData extends SalaryEvent {}

class AddExpense extends SalaryEvent {
  final double amount;
  final String category;
  final DateTime date;
  final String note;
  final String? receiptPath;

  const AddExpense({
    required this.amount,
    required this.category,
    required this.date,
    required this.note,
    this.receiptPath,
  });

  @override
  List<Object?> get props => [amount, category, date, note, receiptPath];
}

class UpdateExpense extends SalaryEvent {
  final ExpenseModel expense;

  const UpdateExpense(this.expense);

  @override
  List<Object?> get props => [expense];
}

class DeleteExpense extends SalaryEvent {
  final String id;

  const DeleteExpense(this.id);

  @override
  List<Object?> get props => [id];
}

class AddSalary extends SalaryEvent {
  final double amount;
  final DateTime month;
  final bool isRecurring;

  const AddSalary({
    required this.amount,
    required this.month,
    this.isRecurring = false,
  });

  @override
  List<Object?> get props => [amount, month, isRecurring];
}

class UpdateSalary extends SalaryEvent {
  final SalaryModel salary;

  const UpdateSalary(this.salary);

  @override
  List<Object?> get props => [salary];
}

class LoadExpensesByMonth extends SalaryEvent {
  final DateTime month;

  const LoadExpensesByMonth(this.month);

  @override
  List<Object?> get props => [month];
}

class SearchExpenses extends SalaryEvent {
  final String query;

  const SearchExpenses(this.query);

  @override
  List<Object?> get props => [query];
}

class UpdateSettings extends SalaryEvent {
  final SettingsModel settings;

  const UpdateSettings(this.settings);

  @override
  List<Object?> get props => [settings];
}

class ChangeTab extends SalaryEvent {
  final int index;
  const ChangeTab(this.index);
  @override
  List<Object?> get props => [index];
}

class ChangeStatsPeriod extends SalaryEvent {
  final int periodIndex; // 0=1DAY, 1=1WEEK, 2=1MONTH, 3=1YEAR, 4=ALL
  const ChangeStatsPeriod(this.periodIndex);
  @override
  List<Object?> get props => [periodIndex];
}

class UpdateBalance extends SalaryEvent {
  final double newBalance;

  const UpdateBalance(this.newBalance);

  @override
  List<Object?> get props => [newBalance];
}

// States
abstract class SalaryState extends Equatable {
  const SalaryState();

  @override
  List<Object?> get props => [];
}

class SalaryInitial extends SalaryState {}

class SalaryLoading extends SalaryState {}

class SalaryLoaded extends SalaryState {
  final List<ExpenseModel> expenses;
  final List<SalaryModel> salaries;
  final List<CategoryModel> categories;
  final SettingsModel settings;
  final DateTime currentMonth;
  final double remainingBalance;
  final double totalExpenses;
  final double totalIncome;
  final Map<String, double> expensesByCategory;
  final Map<int, double> dailyExpenses;
  final int currentTabIndex;
  final int statsPeriodIndex;

  const SalaryLoaded({
    required this.expenses,
    required this.salaries,
    required this.categories,
    required this.settings,
    required this.currentMonth,
    required this.remainingBalance,
    required this.totalExpenses,
    required this.totalIncome,
    required this.expensesByCategory,
    required this.dailyExpenses,
    this.currentTabIndex = 0,
    this.statsPeriodIndex = 2, // 1 MONTH by default
  });

  @override
  List<Object?> get props => [
    expenses,
    salaries,
    categories,
    settings,
    currentMonth,
    remainingBalance,
    totalExpenses,
    totalIncome,
    expensesByCategory,
    dailyExpenses,
    currentTabIndex,
    statsPeriodIndex,
  ];

  SalaryLoaded copyWith({
    List<ExpenseModel>? expenses,
    List<SalaryModel>? salaries,
    List<CategoryModel>? categories,
    SettingsModel? settings,
    DateTime? currentMonth,
    double? remainingBalance,
    double? totalExpenses,
    double? totalIncome,
    Map<String, double>? expensesByCategory,
    Map<int, double>? dailyExpenses,
    int? currentTabIndex,
    int? statsPeriodIndex,
  }) {
    return SalaryLoaded(
      expenses: expenses ?? this.expenses,
      salaries: salaries ?? this.salaries,
      categories: categories ?? this.categories,
      settings: settings ?? this.settings,
      currentMonth: currentMonth ?? this.currentMonth,
      remainingBalance: remainingBalance ?? this.remainingBalance,
      totalExpenses: totalExpenses ?? this.totalExpenses,
      totalIncome: totalIncome ?? this.totalIncome,
      expensesByCategory: expensesByCategory ?? this.expensesByCategory,
      dailyExpenses: dailyExpenses ?? this.dailyExpenses,
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      statsPeriodIndex: statsPeriodIndex ?? this.statsPeriodIndex,
    );
  }
}

class SalaryError extends SalaryState {
  final String message;

  const SalaryError(this.message);

  @override
  List<Object?> get props => [message];
}

// BLoC
class SalaryBloc extends Bloc<SalaryEvent, SalaryState> {
  final SalaryRepository repository;

  SalaryBloc({required this.repository}) : super(SalaryInitial()) {
    on<LoadInitialData>(_onLoadInitialData);
    on<AddExpense>(_onAddExpense);
    on<UpdateExpense>(_onUpdateExpense);
    on<DeleteExpense>(_onDeleteExpense);
    on<AddSalary>(_onAddSalary);
    on<UpdateSalary>(_onUpdateSalary);
    on<LoadExpensesByMonth>(_onLoadExpensesByMonth);
    on<SearchExpenses>(_onSearchExpenses);
    on<UpdateSettings>(_onUpdateSettings);
    on<ChangeTab>(_onChangeTab);
    on<ChangeStatsPeriod>(_onChangeStatsPeriod);
    on<UpdateBalance>(_onUpdateBalance);
  }

  Future<void> _onLoadInitialData(
    LoadInitialData event,
    Emitter<SalaryState> emit,
  ) async {
    try {
      emit(SalaryLoading());

      await repository.initialize();

      final now = DateTime.now();
      final currentMonth = DateTime(now.year, now.month, 1);

      final expenses = await repository.getExpensesByMonth(currentMonth);
      final salaries = await repository.getAllSalaries();
      final categories = await repository.getAllCategories();
      final settings = await repository.getSettings();

      final remainingBalance = await repository.getRemainingBalance(
        currentMonth,
      );
      final totalExpenses = await repository.getTotalExpensesByMonth(
        currentMonth,
      );
      final totalIncome = await repository.getIncomeByMonth(
        currentMonth,
      );
      final expensesByCategory = await repository.getExpensesByCategory(
        currentMonth,
      );
      final dailyExpenses = await repository.getExpensesByDayOfWeek(
        currentMonth,
      );

      emit(
        SalaryLoaded(
          expenses: expenses,
          salaries: salaries,
          categories: categories,
          settings: settings,
          currentMonth: currentMonth,
          remainingBalance: remainingBalance,
          totalExpenses: totalExpenses,
          totalIncome: totalIncome,
          expensesByCategory: expensesByCategory,
          dailyExpenses: dailyExpenses,
        ),
      );
    } catch (e) {
      emit(SalaryError(e.toString()));
    }
  }

  Future<void> _onAddExpense(
    AddExpense event,
    Emitter<SalaryState> emit,
  ) async {
    try {
      final expense = ExpenseModel.create(
        amount: event.amount,
        category: event.category,
        date: event.date,
        note: event.note,
        receiptPath: event.receiptPath,
      );

      await repository.addExpense(expense);

      if (state is SalaryLoaded) {
        final currentState = state as SalaryLoaded;
        await _refreshState(emit, currentState.currentMonth);
      }
    } catch (e) {
      emit(SalaryError(e.toString()));
    }
  }

  Future<void> _onUpdateExpense(
    UpdateExpense event,
    Emitter<SalaryState> emit,
  ) async {
    try {
      await repository.updateExpense(event.expense);

      if (state is SalaryLoaded) {
        final currentState = state as SalaryLoaded;
        await _refreshState(emit, currentState.currentMonth);
      }
    } catch (e) {
      emit(SalaryError(e.toString()));
    }
  }

  Future<void> _onDeleteExpense(
    DeleteExpense event,
    Emitter<SalaryState> emit,
  ) async {
    try {
      await repository.deleteExpense(event.id);

      if (state is SalaryLoaded) {
        final currentState = state as SalaryLoaded;
        await _refreshState(emit, currentState.currentMonth);
      }
    } catch (e) {
      emit(SalaryError(e.toString()));
    }
  }

  Future<void> _onAddSalary(AddSalary event, Emitter<SalaryState> emit) async {
    try {
      final salary = SalaryModel.create(
        amount: event.amount,
        month: event.month,
        isRecurring: event.isRecurring,
      );

      await repository.addSalary(salary);

      if (state is SalaryLoaded) {
        final currentState = state as SalaryLoaded;
        await _refreshState(emit, currentState.currentMonth);
      }
    } catch (e) {
      emit(SalaryError(e.toString()));
    }
  }

  Future<void> _onUpdateSalary(
    UpdateSalary event,
    Emitter<SalaryState> emit,
  ) async {
    try {
      await repository.updateSalary(event.salary);

      if (state is SalaryLoaded) {
        final currentState = state as SalaryLoaded;
        await _refreshState(emit, currentState.currentMonth);
      }
    } catch (e) {
      emit(SalaryError(e.toString()));
    }
  }

  Future<void> _onLoadExpensesByMonth(
    LoadExpensesByMonth event,
    Emitter<SalaryState> emit,
  ) async {
    try {
      await _refreshState(emit, event.month);
    } catch (e) {
      emit(SalaryError(e.toString()));
    }
  }

  Future<void> _onSearchExpenses(
    SearchExpenses event,
    Emitter<SalaryState> emit,
  ) async {
    try {
      final searchResults = await repository.searchExpenses(event.query);

      if (state is SalaryLoaded) {
        final currentState = state as SalaryLoaded;
        emit(currentState.copyWith(expenses: searchResults));
      }
    } catch (e) {
      emit(SalaryError(e.toString()));
    }
  }

  Future<void> _onUpdateSettings(
    UpdateSettings event,
    Emitter<SalaryState> emit,
  ) async {
    try {
      await repository.updateSettings(event.settings);

      if (state is SalaryLoaded) {
        final currentState = state as SalaryLoaded;
        emit(currentState.copyWith(settings: event.settings));
      }
    } catch (e) {
      emit(SalaryError(e.toString()));
    }
  }

  void _onChangeTab(ChangeTab event, Emitter<SalaryState> emit) {
    if (state is SalaryLoaded) {
      final currentState = state as SalaryLoaded;
      emit(currentState.copyWith(currentTabIndex: event.index));
    }
  }

  void _onChangeStatsPeriod(ChangeStatsPeriod event, Emitter<SalaryState> emit) {
    if (state is SalaryLoaded) {
      final currentState = state as SalaryLoaded;
      emit(currentState.copyWith(statsPeriodIndex: event.periodIndex));
    }
  }

  Future<void> _onUpdateBalance(UpdateBalance event, Emitter<SalaryState> emit) async {
    if (state is SalaryLoaded) {
      final currentState = state as SalaryLoaded;
      
      // Calculate the required salary to match the desired balance
      // target_balance = new_salary - totalExpenses  => new_salary = target_balance + totalExpenses
      final currentMonth = currentState.currentMonth;
      final totalExpenses = await repository.getTotalExpensesByMonth(currentMonth);
      final newSalaryAmount = event.newBalance + totalExpenses;

      final salary = SalaryModel.create(
        amount: newSalaryAmount,
        month: currentMonth,
        isRecurring: false,
      );

      await repository.addSalary(salary); // This upserts because id is year-month
      await _refreshState(emit, currentMonth);
    }
  }

  Future<void> _refreshState(Emitter<SalaryState> emit, DateTime month) async {
    final expenses = await repository.getExpensesByMonth(month);
    final salaries = await repository.getAllSalaries();
    final categories = await repository.getAllCategories();
    final settings = await repository.getSettings();

    final remainingBalance = await repository.getRemainingBalance(month);
    final totalExpenses = await repository.getTotalExpensesByMonth(month);
    final totalIncome = await repository.getIncomeByMonth(month);
    final expensesByCategory = await repository.getExpensesByCategory(month);
    final dailyExpenses = await repository.getExpensesByDayOfWeek(month);

    int currentTab = 0;
    int currentPeriod = 2;
    if (state is SalaryLoaded) {
      currentTab = (state as SalaryLoaded).currentTabIndex;
      currentPeriod = (state as SalaryLoaded).statsPeriodIndex;
    }

    if (settings.enableNotifications && settings.enableLowBalanceAlerts && totalIncome > 0) {
      final percentageThresholdValue = totalIncome * (settings.percentageThreshold / 100);
      if (remainingBalance <= settings.lowBalanceThreshold || remainingBalance <= percentageThresholdValue) {
        NotificationService.showLowBalanceNotification(
          remainingBalance: remainingBalance,
          currency: settings.currencySymbol,
        );
      }
    }

    emit(
      SalaryLoaded(
        expenses: expenses,
        salaries: salaries,
        categories: categories,
        settings: settings,
        currentMonth: month,
        remainingBalance: remainingBalance,
        totalExpenses: totalExpenses,
        totalIncome: totalIncome,
        expensesByCategory: expensesByCategory,
        dailyExpenses: dailyExpenses,
        currentTabIndex: currentTab,
        statsPeriodIndex: currentPeriod,
      ),
    );
  }
}
