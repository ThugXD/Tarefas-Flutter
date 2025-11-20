import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/blocs/task/task_event.dart';
import 'package:task_manager/blocs/task/task_state.dart';
import 'package:task_manager/data/repositories/task_repository.dart';

class TaskBloc extends Bloc {
  final TaskRepository _taskRepository;

  TaskBloc({required TaskRepository taskRepository})
      : _taskRepository = taskRepository,
        super(TaskInitial()) {
    on(_onTaskLoadRequested);
    on(_onTaskCreateRequested);
    on(_onTaskUpdateRequested);
    on(_onTaskToggleRequested);
    on(_onTaskDeleteRequested);
  }

  Future _onTaskLoadRequested(
    TaskLoadRequested event,
    Emitter emit,
  ) async {
    emit(TaskLoading());
    
    try {
      final tasks = await _taskRepository.getTasks();
      emit(TaskLoaded(tasks: tasks));
    } catch (e) {
      emit(TaskError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future _onTaskCreateRequested(
    TaskCreateRequested event,
    Emitter emit,
  ) async {
    try {
      await _taskRepository.createTask(event.task);
      add(TaskLoadRequested());
    } catch (e) {
      emit(TaskError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future _onTaskUpdateRequested(
    TaskUpdateRequested event,
    Emitter emit,
  ) async {
    try {
      await _taskRepository.updateTask(event.task);
      add(TaskLoadRequested());
    } catch (e) {
      emit(TaskError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future _onTaskToggleRequested(
    TaskToggleRequested event,
    Emitter emit,
  ) async {
    try {
      await _taskRepository.toggleComplete(event.taskId);
      add(TaskLoadRequested());
    } catch (e) {
      emit(TaskError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future _onTaskDeleteRequested(
    TaskDeleteRequested event,
    Emitter emit,
  ) async {
    try {
      await _taskRepository.deleteTask(event.taskId);
      add(TaskLoadRequested());
    } catch (e) {
      emit(TaskError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }
}