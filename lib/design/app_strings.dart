
class AppStrings {
  AppStrings._();

  // App & Auth
  static const String appName = 'TaskFlow';
  static const String appTagline = 'Manage tasks & stay notified';
  static const String emailHint = 'Email Address';
  static const String passwordHint = 'Password';
  static const String signIn = 'Sign In';
  static const String orDivider = 'OR';
  static const String continueWithGoogle = 'Continue with Google';
  static const String noAccountPrompt = "Don't have an account? ";
  static const String signUp = 'Sign Up';

  // Task List
  static const String myTasksTitle = 'My Tasks';
  static const String searchTasksHint = 'Search tasks...';
  static const String filterAll = 'All';
  static const String filterPending = 'Pending';
  static const String filterCompleted = 'Completed';
  static const String newTaskButton = '+ New Task';

  // Add Task
  static const String addNewTaskTitle = 'Add New Task';
  static const String taskTitleLabel = 'Task Title';
  static const String descriptionLabel = 'Description';
  static const String descriptionHint = 'Description';
  static const String dueDateLabel = 'Due Date';
  static const String priorityLabel = 'Priority';
  static const String saveTaskButton = 'Save Task';

  // Task Details
  static const String taskDetailsTitle = 'Task Details';
  static const String markAsCompleted = 'Mark as Completed';
  static const String markAsPending = 'Mark as Pending';
  static const String duePrefix = 'Due: ';
  static const String createdPrefix = 'Created: ';

  // Priorities & Statuses
  static const String priorityLow = 'Low';
  static const String priorityMedium = 'Medium';
  static const String priorityHigh = 'High';
  static const String statusPending = 'Pending';
  static const String statusCompleted = 'Completed';

  // Notifications
  static const String fcmChannelHeader = 'FCM Notification • New Task';
  static const String fcmNewTaskBodyPrefix = 'You have a new task: ';

  // Sample Seed Data (from mockups)
  static const String sampleDocTitle = 'Update Project Documentation';
  static const String sampleDocDate = 'Dec 15, 2026';

  static const String sampleAssignmentTitle = 'Complete Flutter Assignment';
  static const String sampleAssignmentDesc =
      'Implement Firebase Auth, Cloud Firestore, FCM Push Notifications, and Flutter Local Notifications foreground handling.';
  static const String sampleAssignmentDue = 'Today, 5:00 PM';
  static const String sampleAssignmentDetailDue = 'Dec 15, 2026, 5:00 PM';
  static const String sampleAssignmentCreated = 'Dec 13, 2026';

  static const String samplePushTitle = 'Design Push Notification Flow';
  static const String samplePushDate = 'Dec 13, 2026';
}