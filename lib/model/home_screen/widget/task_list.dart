
enum TaskPriority { low, medium, high }

enum TaskFilter { all, pending, completed }

class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDateLabel,
    required this.createdDateLabel,
    required this.priority,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String description;
  final String dueDateLabel;
  final String createdDateLabel;
  final TaskPriority priority;
  final bool isCompleted;

  TaskItem copyWith({
    String? title,
    String? description,
    String? dueDateLabel,
    String? createdDateLabel,
    TaskPriority? priority,
    bool? isCompleted,
  }) {
    return TaskItem(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDateLabel: dueDateLabel ?? this.dueDateLabel,
      createdDateLabel: createdDateLabel ?? this.createdDateLabel,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}