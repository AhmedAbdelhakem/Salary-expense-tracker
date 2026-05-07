import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';

part 'category_model.g.dart';

@HiveType(typeId: 2)
class CategoryModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final int color;

  @HiveField(3)
  final String icon;

  @HiveField(4)
  final bool isDefault;

  @HiveField(5)
  final DateTime createdAt;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
    this.isDefault = false,
    required this.createdAt,
  });

  factory CategoryModel.create({
    required String name,
    required int color,
    required String icon,
    bool isDefault = false,
  }) {
    return CategoryModel(
      id: name.toLowerCase().replaceAll(' ', '_'),
      name: name,
      color: color,
      icon: icon,
      isDefault: isDefault,
      createdAt: DateTime.now(),
    );
  }

  CategoryModel copyWith({
    String? id,
    String? name,
    int? color,
    String? icon,
    bool? isDefault,
    DateTime? createdAt,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'color': color,
      'icon': icon,
      'isDefault': isDefault,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      color: json['color'],
      icon: json['icon'],
      isDefault: json['isDefault'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  @override
  List<Object?> get props => [id, name, color, icon, isDefault, createdAt];
}
