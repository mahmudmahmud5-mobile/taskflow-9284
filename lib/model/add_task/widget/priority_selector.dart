
import 'package:flutter/material.dart';
import 'package:taskflow/design/app_strings.dart';
import 'package:taskflow/model/home_screen/widget/task_list.dart';
import 'package:taskflow/design/app_colors.dart';

class PrioritySelector extends StatelessWidget {
  const PrioritySelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final TaskPriority selected;
  final ValueChanged<TaskPriority> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          _buildSegment(
            TaskPriority.low,
            AppStrings.priorityLow,
            AppColors.priorityLowText,
          ),
          Container(width: 1, height: 44, color: AppColors.border),
          _buildSegment(
            TaskPriority.medium,
            AppStrings.priorityMedium,
            AppColors.priorityMediumText,
          ),
          Container(width: 1, height: 44, color: AppColors.border),
          _buildSegment(
            TaskPriority.high,
            AppStrings.priorityHigh,
            AppColors.priorityHighText,
          ),
        ],
      ),
    );
  }

  Widget _buildSegment(TaskPriority priority, String label, Color activeBg) {
    final isSelected = selected == priority;

    return Expanded(
      child: InkWell(
        onTap: () => onChanged(priority),
        child: Container(
          height: 44,
          alignment: Alignment.center,
          color: isSelected ? activeBg : AppColors.surface,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color:
              isSelected ? AppColors.textOnPrimary : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}