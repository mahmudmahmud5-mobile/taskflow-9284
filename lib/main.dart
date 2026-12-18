import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:taskflow/design/app_colors.dart';
import 'package:taskflow/firebase_options.dart';
import 'package:taskflow/model/task_flow_shell/task_flow_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      home: const TaskFlowShell(),
    );
  }
}