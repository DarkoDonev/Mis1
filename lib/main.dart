import 'package:flutter/material.dart';
import 'package:mishomework/screens/examDetails.dart';
import 'package:mishomework/screens/raspored.dart';

import 'models/exam.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Raspored Za Ispiti',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      initialRoute: "/",
      routes: {
        "/": (context) =>
            const RasporedPage(title: 'Распоред за испити - 225118'),
        '/details': (context) {
          final exam = ModalRoute.of(context)!.settings.arguments as Exam;
          return ExamDetails(exam: exam);
        }
      },
    );
  }
}
