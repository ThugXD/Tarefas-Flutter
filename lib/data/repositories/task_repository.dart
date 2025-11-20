import 'dart:convert';
import 'package:task_manager/data/models/task_model.dart';
import 'package:task_manager/data/services/api_service.dart';

class TaskRepository {
  final ApiService _apiService = ApiService();

  Future<List> getTasks() async {
    final response = await _apiService.get('/tasks');
    
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => TaskModel.fromJson(json)).toList();
    } else {
      throw Exception('Erro ao carregar tarefas');
    }
  }

  Future createTask(TaskModel task) async {
    final response = await _apiService.post('/tasks', task.toJson());
    
    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return TaskModel.fromJson(data);
    } else {
      throw Exception('Erro ao criar tarefa');
    }
  }

  Future updateTask(TaskModel task) async {
    final response = await _apiService.put(
      '/tasks/${task.id}',
      task.toJson(),
    );
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return TaskModel.fromJson(data);
    } else {
      throw Exception('Erro ao atualizar tarefa');
    }
  }

  Future toggleComplete(int taskId) async {
    final response = await _apiService.post('/tasks/$taskId/toggle', {});
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return TaskModel.fromJson(data);
    } else {
      throw Exception('Erro ao alternar tarefa');
    }
  }

  Future deleteTask(int taskId) async {
    final response = await _apiService.delete('/tasks/$taskId');
    
    if (response.statusCode != 200) {
      throw Exception('Erro ao excluir tarefa');
    }
  }
}