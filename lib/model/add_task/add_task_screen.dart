
import 'package:flutter/material.dart';
import 'package:taskflow/design//app_strings.dart';
import 'package:taskflow/model/home_screen/widget/task_list.dart';
import 'package:taskflow/design//app_colors.dart';
import 'package:taskflow/model/add_task/widget/label_form_field.dart';
import 'package:taskflow/model/add_task/widget/primary_action_button.dart';
import 'package:taskflow/model/add_task/widget/priority_selector.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({
    super.key,
    required this.onSaveTask,
    this.initialTask,
  });

  final ValueChanged<TaskItem> onSaveTask;
  final TaskItem? initialTask;

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  late DateTime _selectedDate;
  late TaskPriority _selectedPriority;

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  bool get _isEditing => widget.initialTask != null;

  @override
  void initState() {
    super.initState();
    final task = widget.initialTask;
    _titleController = TextEditingController(text: task?.title ?? '');
    _descriptionController =
        TextEditingController(text: task?.description ?? '');
    _selectedPriority = task?.priority ?? TaskPriority.high;
    _selectedDate = DateTime.now();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    return '${_months[date.month - 1]} ${date.day}, ${date.year}';
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: AppColors.textOnPrimary,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _handleSave() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final task = TaskItem(
      id: widget.initialTask?.id ?? now.millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      dueDateLabel: _formatDate(_selectedDate),
      createdDateLabel:
      widget.initialTask?.createdDateLabel ?? _formatDate(now),
      priority: _selectedPriority,
      isCompleted: widget.initialTask?.isCompleted ?? false,
    );

    widget.onSaveTask(task);
    Navigator.of(context).pop(task);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        elevation: 0,
        title: Text(
          _isEditing ? 'Edit Task' : AppStrings.addNewTaskTitle,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              LabeledFormField(
                label: AppStrings.taskTitleLabel,
                controller: _titleController,
                hintText: AppStrings.sampleAssignmentTitle,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter a task title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              LabeledFormField(
                label: AppStrings.descriptionLabel,
                controller: _descriptionController,
                hintText: AppStrings.descriptionHint,
                minLines: 4,
                maxLines: 6,
                textInputAction: TextInputAction.newline,
              ),
              const SizedBox(height: 18),
              const Text(
                AppStrings.dueDateLabel,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: _pickDueDate,
                borderRadius: BorderRadius.circular(10),
                child: InputDecorator(
                  decoration: LabeledFormField.decoration(
                    suffixIcon: const Icon(
                      Icons.calendar_today_outlined,
                      size: 18,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  child: Text(
                    _formatDate(_selectedDate),
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                AppStrings.priorityLabel,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              PrioritySelector(
                selected: _selectedPriority,
                onChanged: (priority) {
                  setState(() => _selectedPriority = priority);
                },
              ),
              const SizedBox(height: 36),
              PrimaryActionButton(
                label: _isEditing ? 'Update Task' : AppStrings.saveTaskButton,
                onPressed: _handleSave,
              ),
            ],
          ),
        ),
      ),
    );
  }
}