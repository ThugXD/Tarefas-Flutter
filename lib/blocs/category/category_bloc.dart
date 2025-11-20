import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/blocs/category/category_event.dart';
import 'package:task_manager/blocs/category/category_state.dart';
import 'package:task_manager/data/repositories/category_repository.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryRepository _categoryRepository;

  CategoryBloc({required CategoryRepository categoryRepository})
    : _categoryRepository = categoryRepository,
      super(CategoryInitial()) {
    on<CategoryLoadRequested>(_onCategoryLoadRequested);
    on<CategoryCreateRequested>(_onCategoryCreateRequested);
    on<CategoryUpdateRequested>(_onCategoryUpdateRequested);
    on<CategoryDeleteRequested>(_onCategoryDeleteRequested);
  }

  Future<void> _onCategoryLoadRequested(
    CategoryLoadRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());

    try {
      final categories = await _categoryRepository.getCategories();
      emit(CategoryLoaded(categories: categories));
    } catch (e) {
      emit(CategoryError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onCategoryCreateRequested(
    CategoryCreateRequested event,
    Emitter<CategoryState> emit,
  ) async {
    try {
      await _categoryRepository.createCategory(event.category);
      add(CategoryLoadRequested());
    } catch (e) {
      emit(CategoryError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onCategoryUpdateRequested(
    CategoryUpdateRequested event,
    Emitter<CategoryState> emit,
  ) async {
    try {
      await _categoryRepository.updateCategory(event.category);
      add(CategoryLoadRequested());
    } catch (e) {
      emit(CategoryError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onCategoryDeleteRequested(
    CategoryDeleteRequested event,
    Emitter<CategoryState> emit,
  ) async {
    try {
      await _categoryRepository.deleteCategory(event.categoryId);
      add(CategoryLoadRequested());
    } catch (e) {
      emit(CategoryError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }
}
