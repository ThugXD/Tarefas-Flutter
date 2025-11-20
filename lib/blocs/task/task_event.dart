import 'package:equatable/equatable.dart';
import 'package:task_manager/data/models/task_model.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List get props => [];
}

class TaskLoadRequested extends TaskEvent {}

class TaskCreateRequested extends TaskEvent {
  final TaskModel task;

  const TaskCreateRequested({required this.task});

  @override
  List get props => [task];
}

class TaskUpdateRequested extends TaskEvent {
  final TaskModel task;

  const TaskUpdateRequested({required this.task});

  @override
  List get props => [task];
}

class TaskToggleRequested extends TaskEvent {
  final int taskId;

  const TaskToggleRequested({required this.taskId});

  @override
  List get props => [taskId];
}

class TaskDeleteRequested extends TaskEvent {
  final int taskId;

  const TaskDeleteRequested({required this.taskId});

  @override
  List get props => [taskId];
}