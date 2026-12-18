
import 'package:flutter/material.dart';
import 'package:taskflow/design//app_strings.dart';
import 'package:taskflow/model/home_screen/widget/task_list.dart';
import 'package:taskflow/design//app_colors.dart';
import 'package:taskflow/model/add_task/widget/primary_action_button.dart';
import 'package:taskflow/model/task_details/widget/task_meta_row.dart';

class TaskDetailsScreen extends StatefulWidget {
  const TaskDetailsScreen({
    super.key,
    required this.task,
    required this.onTaskUpdated,
    required this.onTaskDeleted,
    this.onEditTask,
  });

  final TaskItem task;
  final ValueChanged<TaskItem> onTaskUpdated;
  final ValueChanged<String> onTaskDeleted;
  final Future<TaskItem?> Function(TaskItem currentTask)? onEditTask;

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  late TaskItem _task;

  @override
  void initState() {
    super.initState();
    _task = widget.task;
  }

  void _toggleCompleted() {
    final updated = _task.copyWith(isCompleted: !_task.isCompleted);
    setState(() => _task = updated);
    widget.onTaskUpdated(updated);
  }

  Future<void> _handleEdit() async {
    if (widget.onEditTask == null) return;
    final edited = await widget.onEditTask!(_task);
    if (edited == null || !mounted) return;
    setState(() => _task = edited);
    widget.onTaskUpdated(edited);
  }

  Future<void> _handleDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.priorityHighText,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    widget.onTaskDeleted(_task.id);
    Navigator.of(context).pop(_task.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        elevation: 0,
        title: const Text(
          AppStrings.taskDetailsTitle,
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        actions: [
          if (widget.onEditTask != null)
            IconButton(
              onPressed: _handleEdit,
              icon: const Icon(Icons.edit_outlined),
              tooltip: 'Edit task',
            ),
          IconButton(
            onPressed: _handleDelete,
            icon: const Icon(Icons.delete_outline_rounded),
            tooltip: 'Delete task',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _TaskBadge.status(_task.isCompleted),
                          _TaskBadge.priority(_task.priority),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text(
                        _task.title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        _task.description.isEmpty
                            ? 'No description provided.'
                            : _task.description,
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppColors.textSecondary,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      TaskMetaRow(
                        icon: Icons.calendar_today_outlined,
                        label: '${AppStrings.duePrefix}${_task.dueDateLabel}',
                      ),
                      const SizedBox(height: 12),
                      TaskMetaRow(
                        icon: Icons.event_note_outlined,
                        label:
                        '${AppStrings.createdPrefix}${_task.createdDateLabel}',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              PrimaryActionButton(
                label: _task.isCompleted
                    ? AppStrings.markAsPending
                    : AppStrings.markAsCompleted,
                onPressed: _toggleCompleted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TaskBadge extends StatelessWidget {
  const _TaskBadge({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.icon,
  });

  factory _TaskBadge.status(bool isCompleted) {
    return _TaskBadge(
      icon: isCompleted
          ? Icons.check_circle_outline_rounded
          : Icons.schedule_rounded,
      label: isCompleted ? AppStrings.statusCompleted : AppStrings.statusPending,
      backgroundColor:
      isCompleted ? AppColors.statusCompletedBg : AppColors.statusPendingBg,
      textColor:
      isCompleted ? AppColors.statusCompletedText : AppColors.statusPendingText,
    );
  }

  factory _TaskBadge.priority(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return const _TaskBadge(
          label: AppStrings.priorityLow,
          backgroundColor: AppColors.priorityLowBg,
          textColor: AppColors.priorityLowText,
        );
      case TaskPriority.medium:
        return const _TaskBadge(
          label: AppStrings.priorityMedium,
          backgroundColor: AppColors.priorityMediumBg,
          textColor: AppColors.priorityMediumText,
        );
      case TaskPriority.high:
        return const _TaskBadge(
          label: AppStrings.priorityHigh,
          backgroundColor: AppColors.priorityHighText,
          textColor: AppColors.textOnPrimary,
        );
    }
  }

  final String label;
  final Color backgroundColor;
  final Color textColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 15, color: textColor),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}