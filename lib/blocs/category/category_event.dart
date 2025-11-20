import 'package:equatable/equatable.dart';
import 'package:task_manager/data/models/category_model.dart';

abstract class CategoryEvent extends Equatable {
  const CategoryEvent();

  @override
  List get props => [];
}

class CategoryLoadRequested extends CategoryEvent {}

class CategoryCreateRequested extends CategoryEvent {
  final CategoryModel category;

  const CategoryCreateRequested({required this.category});

  @override
  List get props => [category];
}

class CategoryUpdateRequested extends CategoryEvent {
  final CategoryModel category;

  const CategoryUpdateRequested({required this.category});

  @override
  List get props => [category];
}

class CategoryDeleteRequested extends CategoryEvent {
  final int categoryId;

  const CategoryDeleteRequested({required this.categoryId});

  @override
  List get props => [categoryId];
}