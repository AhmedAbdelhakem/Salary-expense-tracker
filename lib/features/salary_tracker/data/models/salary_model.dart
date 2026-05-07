import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';

part 'salary_model.g.dart';

@HiveType(typeId: 1)
class SalaryModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final double amount;

  @HiveField(2)
  final DateTime month;

  @HiveField(3)
  final DateTime createdAt;

  @HiveField(4)
  final DateTime updatedAt;

  @HiveField(5)
  final bool isRecurring;

  const SalaryModel({
    required this.id,
    required this.amount,
    required this.month,
    required this.createdAt,
    required this.updatedAt,
    this.isRecurring = false,
  });

  factory SalaryModel.create({
    required double amount,
    required DateTime month,
    bool isRecurring = false,
  }) {
    final now = DateTime.now();
    return SalaryModel(
      id: '${month.year}-${month.month.toString().padLeft(2, '0')}',
      amount: amount,
      month: month,
      createdAt: now,
      updatedAt: now,
      isRecurring: isRecurring,
    );
  }

  SalaryModel copyWith({
    String? id,
    double? amount,
    DateTime? month,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isRecurring,
  }) {
    return SalaryModel(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      month: month ?? this.month,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
      isRecurring: isRecurring ?? this.isRecurring,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'month': month.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isRecurring': isRecurring,
    };
  }

  factory SalaryModel.fromJson(Map<String, dynamic> json) {
    return SalaryModel(
      id: json['id'],
      amount: json['amount'].toDouble(),
      month: DateTime.parse(json['month']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      isRecurring: json['isRecurring'] ?? false,
    );
  }

  @override
  List<Object?> get props => [
    id,
    amount,
    month,
    createdAt,
    updatedAt,
    isRecurring,
  ];
}
