import 'dart:convert';
import 'package:task_manager/data/models/user_model.dart';
import 'package:task_manager/data/services/api_service.dart';

class AuthRepository {
  final ApiService _apiService = ApiService();

  Future register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await _apiService.post('/register', {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
    });

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      await _apiService.saveToken(data['token']);
      return UserModel.fromJson(data['user']);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Erro ao registrar');
    }
  }

  Future login({
    required String email,
    required String password,
  }) async {
    final response = await _apiService.post('/login', {
      'email': email,
      'password': password,
    });

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      await _apiService.saveToken(data['token']);
      return UserModel.fromJson(data['user']);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Credenciais inválidas');
    }
  }

  Future logout() async {
    try {
      await _apiService.post('/logout', {});
    } finally {
      await _apiService.removeToken();
    }
  }

  Future getCurrentUser() async {
    final response = await _apiService.get('/user');
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return UserModel.fromJson(data);
    } else {
      throw Exception('Erro ao carregar usuário');
    }
  }

  Future isLoggedIn() async {
    final token = await _apiService.getToken();
    return token != null;
  }
}
