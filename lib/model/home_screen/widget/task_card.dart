
import 'package:flutter/material.dart';
import 'package:taskflow/design/app_strings.dart';
import 'package:taskflow/design/app_colors.dart';
import 'package:taskflow/model/home_screen/widget/task_list.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
    required this.onToggleComplete,
  });

  final TaskItem task;
  final VoidCallback onTap;
  final VoidCallback onToggleComplete;

  @override
  Widget build(BuildContext context) {
    final badgeColors = _priorityColors(task.priority);

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.divider),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: onToggleComplete,
                child: Padding(
                  padding: const EdgeInsets.only(top: 2, right: 10),
                  child: Icon(
                    task.isCompleted
                        ? Icons.check_box_rounded
                        : Icons.check_box_outline_blank_rounded,
                    size: 22,
                    color: task.isCompleted
                        ? AppColors.textMuted
                        : AppColors.textSecondary,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            task.title,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: task.isCompleted
                                  ? AppColors.textSecondary
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _PriorityBadge(
                          label: _priorityLabel(task.priority),
                          backgroundColor: badgeColors.$1,
                          textColor: badgeColors.$2,
                          isSolid: task.priority == TaskPriority.high,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_outlined,
                          size: 14,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          task.dueDateLabel,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _priorityLabel(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return AppStrings.priorityLow;
      case TaskPriority.medium:
        return AppStrings.priorityMedium;
      case TaskPriority.high:
        return AppStrings.priorityHigh;
    }
  }

  (Color, Color) _priorityColors(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return (AppColors.priorityLowBg, AppColors.priorityLowText);
      case TaskPriority.medium:
        return (AppColors.priorityMediumBg, AppColors.priorityMediumText);
      case TaskPriority.high:
        return (AppColors.priorityHighText, AppColors.textOnPrimary);
    }
  }
}

class _PriorityBadge extends StatelessWidget {
  const _PriorityBadge({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.isSolid = false,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;
  final bool isSolid;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isSolid ? AppColors.textOnPrimary : textColor,
        ),
      ),
    );
  }
}