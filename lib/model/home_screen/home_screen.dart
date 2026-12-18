import 'package:flutter/material.dart';
import 'package:taskflow/design//app_strings.dart';
import 'package:taskflow/model/home_screen/widget/task_list.dart';
import 'package:taskflow/design//app_colors.dart';
import 'package:taskflow/model/home_screen/widget/task_card.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({
    super.key,
    required this.onAddTask,
    required this.onTaskTap,
    required this.onNotificationsTap,
    required this.onSignOut,
  });

  final VoidCallback onAddTask;
  final ValueChanged<TaskItem> onTaskTap;
  final VoidCallback onNotificationsTap;
  final VoidCallback onSignOut;

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final _searchController = TextEditingController();
  TaskFilter _selectedFilter = TaskFilter.all;

  // Sample seed items matching the mockup
  final List<TaskItem> _tasks = [
    const TaskItem(
      id: '1',
      title: AppStrings.sampleDocTitle,
      description: 'Update README and API documentation.',
      dueDateLabel: AppStrings.sampleDocDate,
      createdDateLabel: AppStrings.samplePushDate,
      priority: TaskPriority.low,
      isCompleted: true,
    ),
    const TaskItem(
      id: '2',
      title: AppStrings.sampleAssignmentTitle,
      description: AppStrings.sampleAssignmentDesc,
      dueDateLabel: AppStrings.sampleAssignmentDue,
      createdDateLabel: AppStrings.sampleAssignmentCreated,
      priority: TaskPriority.high,
      isCompleted: false,
    ),
    const TaskItem(
      id: '3',
      title: AppStrings.samplePushTitle,
      description: 'Plan foreground and background FCM handling.',
      dueDateLabel: AppStrings.samplePushDate,
      createdDateLabel: AppStrings.samplePushDate,
      priority: TaskPriority.medium,
      isCompleted: false,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<TaskItem> get _filteredTasks {
    final query = _searchController.text.trim().toLowerCase();

    return _tasks.where((task) {
      final matchesFilter = switch (_selectedFilter) {
        TaskFilter.all => true,
        TaskFilter.pending => !task.isCompleted,
        TaskFilter.completed => task.isCompleted,
      };

      final matchesSearch =
          query.isEmpty || task.title.toLowerCase().contains(query);

      return matchesFilter && matchesSearch;
    }).toList();
  }

  void _toggleTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    setState(() {
      _tasks[index] = _tasks[index].copyWith(
        isCompleted: !_tasks[index].isCompleted,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleTasks = _filteredTasks;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        elevation: 0,
        title: const Text(
          AppStrings.myTasksTitle,
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        actions: [
          IconButton(
            onPressed: widget.onNotificationsTap,
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          IconButton(
            onPressed: widget.onSignOut,
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: AppStrings.searchTasksHint,
                hintStyle: const TextStyle(color: AppColors.textMuted),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: AppColors.textSecondary,
                ),
                filled: true,
                fillColor: AppColors.surface,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _FilterChipButton(
                  label: AppStrings.filterAll,
                  isSelected: _selectedFilter == TaskFilter.all,
                  onTap: () => setState(() => _selectedFilter = TaskFilter.all),
                ),
                const SizedBox(width: 8),
                _FilterChipButton(
                  label: AppStrings.filterPending,
                  isSelected: _selectedFilter == TaskFilter.pending,
                  onTap: () =>
                      setState(() => _selectedFilter = TaskFilter.pending),
                ),
                const SizedBox(width: 8),
                _FilterChipButton(
                  label: AppStrings.filterCompleted,
                  isSelected: _selectedFilter == TaskFilter.completed,
                  onTap: () =>
                      setState(() => _selectedFilter = TaskFilter.completed),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: visibleTasks.isEmpty
                  ? const Center(
                child: Text(
                  'No tasks found',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.textSecondary,
                  ),
                ),
              )
                  : ListView.separated(
                padding: const EdgeInsets.only(bottom: 88),
                itemCount: visibleTasks.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final task = visibleTasks[index];
                  return TaskCard(
                    task: task,
                    onTap: () => widget.onTaskTap(task),
                    onToggleComplete: () => _toggleTask(task.id),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: widget.onAddTask,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        label: const Text(
          AppStrings.newTaskButton,
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surfaceMuted,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? AppColors.textOnPrimary : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}