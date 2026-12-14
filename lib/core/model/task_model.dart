import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'task_model.g.dart';

@HiveType(typeId: 1)
class TaskModel extends HiveObject {
  @HiveField(0)
  final String taskId;
  @HiveField(1)
  final String? taskTitle;
  @HiveField(2)
  final String? taskDiscription;
  @HiveField(3)
  final DateTime? createdAt;
  @HiveField(4)
  final bool? hasReminder;
  @HiveField(5)
  final DateTime? reminderTime;
  @HiveField(6)
  final bool? isCompleted;

  TaskModel({
    String? taskId,
    this.taskTitle,
    this.taskDiscription,
    this.createdAt,
    this.hasReminder,
    this.reminderTime,
    this.isCompleted,
  }) : taskId = taskId ?? const Uuid().v4();

  TaskModel copyWith({
    String? taskId,
    String? taskTitle,
    String? taskDiscription,
    DateTime? createdAt,
    bool? hasReminder,
    DateTime? reminderTime,
    bool? isCompleted,
  }) {
    return TaskModel(
      taskId: taskId ?? this.taskId,
      taskTitle: taskTitle ?? this.taskTitle,
      taskDiscription: taskDiscription ?? this.taskDiscription,
      createdAt: createdAt ?? this.createdAt,
      hasReminder: hasReminder ?? this.hasReminder,
      reminderTime: reminderTime ?? this.reminderTime,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
