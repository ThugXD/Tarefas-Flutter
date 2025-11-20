import 'package:equatable/equatable.dart';
import 'package:task_manager/data/models/task_model.dart';

abstract class TaskState extends Equatable {
  const TaskState();

  @override
  List get props => [];
}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TaskLoaded extends TaskState {
  final List tasks;

  const TaskLoaded({required this.tasks});

  List get completedTasks => 
      tasks.where((task) => task.completed).toList();
  
  List get pendingTasks => 
      tasks.where((task) => !task.completed).toList();

  @override
  List get props => [tasks];
}

class TaskError extends TaskState {
  final String message;

  const TaskError({required this.message});

  @override
  List get props => [message];
}