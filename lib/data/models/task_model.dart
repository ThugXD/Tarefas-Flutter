import 'package:equatable/equatable.dart';
import 'package:task_manager/data/models/category_model.dart';


class TaskModel extends Equatable {
  final int? id;
  final String title;
  final String? description;
  final bool completed;
  final DateTime? dueDate;
  final int? categoryId;
  final CategoryModel? category;

  const TaskModel({
    this.id,
    required this.title,
    this.description,
    this.completed = false,
    this.dueDate,
    this.categoryId,
    this.category,
  });

  factory TaskModel.fromJson(Map json) {
    return TaskModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      completed: json['completed'] ?? false,
      dueDate: json['due_date'] != null 
          ? DateTime.parse(json['due_date']) 
          : null,
      categoryId: json['category_id'],
      category: json['category'] != null 
          ? CategoryModel.fromJson(json['category']) 
          : null,
    );
  }

  Map toJson() {
    return {
      'title': title,
      'description': description,
      'completed': completed,
      'due_date': dueDate?.toIso8601String().split('T')[0],
      'category_id': categoryId,
    };
  }

  TaskModel copyWith({
    int? id,
    String? title,
    String? description,
    bool? completed,
    DateTime? dueDate,
    int? categoryId,
    CategoryModel? category,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      completed: completed ?? this.completed,
      dueDate: dueDate ?? this.dueDate,
      categoryId: categoryId ?? this.categoryId,
      category: category ?? this.category,
    );
  }

  @override
  List get props => [id, title, description, completed, dueDate, categoryId, category];
}