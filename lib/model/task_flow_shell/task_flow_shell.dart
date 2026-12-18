
import 'package:flutter/material.dart';
import 'package:taskflow/design//app_strings.dart';
import 'package:taskflow/model/home_screen/widget/task_list.dart';
import 'package:taskflow/model/add_task/add_task_screen.dart';
import 'package:taskflow/model/flash_page/flash_page.dart';
import 'package:taskflow/model/task_details/task_details_screen.dart';
import 'package:taskflow/model/home_screen/home_screen.dart';


class TaskFlowShell extends StatefulWidget {
  const TaskFlowShell({super.key, this.startSignedIn = false});

  final bool startSignedIn;

  @override
  State<TaskFlowShell> createState() => _TaskFlowShellState();
}

class _TaskFlowShellState extends State<TaskFlowShell> {
  final _navKey = GlobalKey<NavigatorState>();

  late final List<TaskItem> _tasks = [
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

  void _upsertTask(TaskItem task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    setState(() {
      if (index == -1) {
        _tasks.insert(0, task);
      } else {
        _tasks[index] = task;
      }
    });
  }

  void _deleteTask(String id) {
    setState(() => _tasks.removeWhere((t) => t.id == id));
  }

  void _openTaskList({bool replace = false}) {
    final route = MaterialPageRoute<void>(
      builder: (_) => TaskListScreen(
        onAddTask: _openAddTask,
        onTaskTap: _openTaskDetails,
        onNotificationsTap: () {
          final ctx = _navKey.currentContext;
          if (ctx == null) return;
          ScaffoldMessenger.of(ctx).showSnackBar(
            const SnackBar(content: Text('Notifications screen not wired yet.')),
          );
        },
        onSignOut: _openSignIn,
      ),
    );

    if (replace) {
      _navKey.currentState?.pushReplacement(route);
    } else {
      _navKey.currentState?.push(route);
    }
  }

  void _openSignIn() {
    _navKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => SignInScreen(
          onEmailSignIn: (email, password) async {
            await Future.delayed(const Duration(milliseconds: 600));
          },
          onGoogleSignIn: () async {
            await Future.delayed(const Duration(milliseconds: 600));
          },
          onNavigateToSignUp: () {
            final ctx = _navKey.currentContext;
            if (ctx == null) return;
            ScaffoldMessenger.of(ctx).showSnackBar(
              const SnackBar(content: Text('Sign Up screen not wired yet.')),
            );
          },
          onSignInSuccess: () => _openTaskList(replace: true),
        ),
      ),
          (_) => false,
    );
  }

  void _openAddTask() {
    _navKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => AddTaskScreen(
          onSaveTask: _upsertTask,
        ),
      ),
    );
  }

  void _openTaskDetails(TaskItem task) {
    _navKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => TaskDetailsScreen(
          task: task,
          onTaskUpdated: _upsertTask,
          onTaskDeleted: _deleteTask,
          onEditTask: (current) async {
            final edited = await _navKey.currentState?.push<TaskItem>(
              MaterialPageRoute<TaskItem>(
                builder: (_) => AddTaskScreen(
                  initialTask: current,
                  onSaveTask: _upsertTask,
                ),
              ),
            );
            return edited;
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: _navKey,
      onGenerateInitialRoutes: (_, __) => [
        MaterialPageRoute<void>(
          builder: (_) => widget.startSignedIn
              ? TaskListScreen(
            onAddTask: _openAddTask,
            onTaskTap: _openTaskDetails,
            onNotificationsTap: () {},
            onSignOut: _openSignIn,
          )
              : SignInScreen(
            onEmailSignIn: (email, password) async {
              await Future.delayed(const Duration(milliseconds: 600));
            },
            onGoogleSignIn: () async {
              await Future.delayed(const Duration(milliseconds: 600));
            },
            onNavigateToSignUp: () {},
            onSignInSuccess: () => _openTaskList(replace: true),
          ),
        ),
      ],
    );
  }
}