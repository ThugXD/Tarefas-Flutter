import 'dart:convert';
import 'package:task_manager/data/models/category_model.dart';
import 'package:task_manager/data/services/api_service.dart';

class CategoryRepository {
  final ApiService _apiService = ApiService();

  Future<List> getCategories() async {
    final response = await _apiService.get('/categories');
    
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => CategoryModel.fromJson(json)).toList();
    } else {
      throw Exception('Erro ao carregar categorias');
    }
  }

  Future createCategory(CategoryModel category) async {
    final response = await _apiService.post(
      '/categories',
      category.toJson(),
    );
    
    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return CategoryModel.fromJson(data);
    } else {
      throw Exception('Erro ao criar categoria');
    }
  }

  Future updateCategory(CategoryModel category) async {
    final response = await _apiService.put(
      '/categories/${category.id}',
      category.toJson(),
    );
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return CategoryModel.fromJson(data);
    } else {
      throw Exception('Erro ao atualizar categoria');
    }
  }

  Future deleteCategory(int categoryId) async {
    final response = await _apiService.delete('/categories/$categoryId');
    
    if (response.statusCode != 200) {
      throw Exception('Erro ao excluir categoria');
    }
  }
}