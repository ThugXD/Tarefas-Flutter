import 'package:equatable/equatable.dart';

class CategoryModel extends Equatable {
  final int? id;
  final String name;
  final String color;
  final int? tasksCount;

  const CategoryModel({
    this.id,
    required this.name,
    required this.color,
    this.tasksCount,
  });

  factory CategoryModel.fromJson(Map json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      color: json['color'] ?? '#3498db',
      tasksCount: json['tasks_count'],
    );
  }

  Map toJson() {
    return {
      'name': name,
      'color': color,
    };
  }

  CategoryModel copyWith({
    int? id,
    String? name,
    String? color,
    int? tasksCount,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      tasksCount: tasksCount ?? this.tasksCount,
    );
  }

  @override
  List get props => [id, name, color, tasksCount];
}