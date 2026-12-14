import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:pro_todo/core/model/task_model.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());
  final List<TaskModel> taskModelList = [];
  static const String taskBoxName = 'task';
  final taskBox = Hive.box<TaskModel>(taskBoxName);

  void loadTasks() {
    try {
      emit(TaskLoading());
      taskModelList.clear();
      final loadedTask = taskBox.values.toList();
      taskModelList.addAll(loadedTask);
      emit(TaskSuccess(taskModelList: List.from(taskModelList)));
    } catch (e) {
      emit(TaskError(message: e.toString()));
    }
  }

  void loadNote() => loadTasks();

  Future<void> toggleTaskCompleted(TaskModel task) async {
    await toggleTask(task.taskId);
  }

  Future<void> saveTask(TaskModel taskModel) async {
    try {
      emit(TaskLoading());
      taskModelList.add(taskModel);
      await taskBox.put(taskModel.taskId, taskModel);
      log('Task Model is Completed: ${taskModel.isCompleted.toString()}');
      emit(TaskSuccess(taskModelList: List.from(taskModelList)));
    } catch (e) {
      emit(TaskError(message: e.toString()));
    }
  }

  Future<void> toggleTask(String taskId) async {
    try {
      final index = taskModelList.indexWhere((t) => t.taskId == taskId);
      if (index == -1) return;
      final task = taskModelList[index];
      final updatedTask = task.copyWith(
        isCompleted: !(task.isCompleted ?? false),
      );
      taskModelList[index] = updatedTask;
      await taskBox.put(taskId, updatedTask);
      emit(TaskSuccess(taskModelList: List.from(taskModelList)));
    } catch (e) {
      emit(TaskError(message: e.toString()));
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      taskModelList.removeWhere((t) => t.taskId == taskId);
      await taskBox.delete(taskId);
      emit(TaskSuccess(taskModelList: List.from(taskModelList)));
    } catch (e) {
      emit(TaskError(message: e.toString()));
    }
  }
}
