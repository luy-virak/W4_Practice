// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class FinanceService {
//   final int totalIncomes;
//   final int totalExpenses;

//   FinanceService({required this.totalIncomes, required this.totalExpenses});
// }

// void main() {
//   runApp(MaterialApp(home: Provider<FinanceService>(
//     create: (_) => FinanceService(totalIncomes: 1000, totalExpenses: 500),
//     child: const FinanceApp(),
//   )));
// }

// class FinanceApp extends StatelessWidget {
//   const FinanceApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     FinanceService financeService = context.read<FinanceService>();
//     return Scaffold(body: Text("expenses = ${financeService.totalExpenses}"));
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// SERVICES

class StudentsService {
  String getStudents() => "Students loaded";
}

class CourseService {
  String getCourses() => "Courses loaded";
}

class GradesService {
  String getGrades() => "Grades loaded";
}



// MAIN ---------------------------------------

void main() {
  runApp(MultiProvider(
    providers: [
      Provider<StudentsService>(create: (_) => StudentsService()),
      Provider<CourseService>(create: (_) => CourseService()),
      Provider<GradesService>(create: (_) => GradesService()),
    ],
    child: MaterialApp(home: App()),
  ));
}

// UI
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(title: const Text("School App - Global Services")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [StudentsScreen(), CoursesScreen(), GradesScreen(), SettingsScreen()],
      ),
    );
  }
}

class StudentsScreen extends StatelessWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Use Provider
    final data = context.read<StudentsService>().getStudents();

    return Text("StudentsScreen → $data");
  }
}

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = context.read<CourseService>().getCourses();

    return Text("CoursesScreen → $data");
  }
}

class GradesScreen extends StatelessWidget {
  const GradesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Use Provider
    final grades = context.read<GradesService>().getGrades();
    final students = context.read<StudentsService>().getStudents();
    final courses = context.read<CourseService>().getCourses();

    return Text("GradesScreen → $grades for $students for $courses");
  }
}


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Text("Seeting");
  }
}