import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';

part 'expense_model.g.dart';

@HiveType(typeId: 0)
class ExpenseModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final double amount;

  @HiveField(2)
  final String category;

  @HiveField(3)
  final DateTime date;

  @HiveField(4)
  final String note;

  @HiveField(5)
  final String? receiptPath;

  @HiveField(6)
  final DateTime createdAt;

  @HiveField(7)
  final DateTime updatedAt;

  const ExpenseModel({
    required this.id,
    required this.amount,
    required this.category,
    required this.date,
    required this.note,
    this.receiptPath,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ExpenseModel.create({
    required double amount,
    required String category,
    required DateTime date,
    required String note,
    String? receiptPath,
  }) {
    final now = DateTime.now();
    return ExpenseModel(
      id: now.millisecondsSinceEpoch.toString(),
      amount: amount,
      category: category,
      date: date,
      note: note,
      receiptPath: receiptPath,
      createdAt: now,
      updatedAt: now,
    );
  }

  ExpenseModel copyWith({
    String? id,
    double? amount,
    String? category,
    DateTime? date,
    String? note,
    String? receiptPath,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ExpenseModel(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
      note: note ?? this.note,
      receiptPath: receiptPath ?? this.receiptPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
      'note': note,
      'receiptPath': receiptPath,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory ExpenseModel.fromJson(Map<String, dynamic> json) {
    return ExpenseModel(
      id: json['id'],
      amount: json['amount'].toDouble(),
      category: json['category'],
      date: DateTime.parse(json['date']),
      note: json['note'],
      receiptPath: json['receiptPath'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  @override
  List<Object?> get props => [
    id,
    amount,
    category,
    date,
    note,
    receiptPath,
    createdAt,
    updatedAt,
  ];
}
