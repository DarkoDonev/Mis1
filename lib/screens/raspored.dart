import 'package:flutter/material.dart';
import 'package:mishomework/screens/examDetails.dart';

import '../models/exam.dart';

class RasporedPage extends StatefulWidget {
  const RasporedPage({super.key, required this.title});

  final String title;

  @override
  State<RasporedPage> createState() => _RasporedPageState();
}

class _RasporedPageState extends State<RasporedPage> {
  List<Exam> get exams => getExams();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Stack(
        children: [
          Scaffold(
            appBar: AppBar(
              backgroundColor: Theme.of(context).colorScheme.inversePrimary,
              title: Text(widget.title),
            ),
            body: Padding(
              padding: EdgeInsets.all(10),
              child: ListView.builder(
                itemCount: exams.length,
                itemBuilder: (context, index) {
                  final exam = exams[index];
                  return Card(
                    color: getColor(exam),
                    margin: EdgeInsets.all(10),
                    child: GestureDetector(
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ExamDetails(exam: exam),
                            ),
                          );
                        },
                        title: Text(
                          exam.subjectName,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.calendar_today, size: 16),
                                SizedBox(width: 4),
                                Text(exam.time.toString()),
                              ],
                            ),
                            SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.room, size: 16),
                                SizedBox(width: 4),
                                Text(exam.rooms.join(', ')),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Positioned(
            bottom: 16,
            right: 16,
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                exams.length.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Exam> getExams() {
    List<Exam> exms = [];

    // Use add() instead of index assignment
    exms.add(
      Exam(
        subjectName: 'Калкулус 1',
        time: DateTime(2026, 1, 12, 14, 30),
        rooms: ["223", "305"],
      ),
    );
    exms.add(
      Exam(
        subjectName: 'Калкулус 2',
        time: DateTime(2026, 1, 13, 14, 30),
        rooms: ["223", "305"],
      ),
    );
    exms.add(
      Exam(
        subjectName: 'Веројатност и Статистика',
        time: DateTime(2026, 1, 13, 12, 30),
        rooms: ["118", "225"],
      ),
    );
    exms.add(
      Exam(
        subjectName: 'Вградливи Микропроцесорски Системи',
        time: DateTime(2026, 1, 10, 14, 30),
        rooms: ["B 1", "B 3.1"],
      ),
    );
    exms.add(
      Exam(
        subjectName: 'Структурно Програмирање',
        time: DateTime(2026, 1, 15, 10, 30),
        rooms: ["B1"],
      ),
    );
    exms.add(
      Exam(
        subjectName: 'Компјутерски мрежи и безбедност',
        time: DateTime(2026, 1, 15, 19, 30),
        rooms: ["215"],
      ),
    );
    exms.add(
      Exam(
        subjectName: 'Напредно програмирање',
        time: DateTime(2026, 1, 3, 10, 30),
        rooms: ["200AB"],
      ),
    );
    exms.add(
      Exam(
        subjectName: 'Компјутерски Архетектури',
        time: DateTime(2026, 1, 3, 10, 30),
        rooms: ["200V"],
      ),
    );
    exms.add(
      Exam(
        subjectName: 'Ел-Влада',
        time: DateTime(2025, 11, 30, 10, 00),
        rooms: ["112"],
      ),
    );
    exms.add(
      Exam(
        subjectName: 'Маркетинг',
        time: DateTime(2025, 1, 19, 20, 30),
        rooms: ["315"],
      ),
    );

    exms.sort((a, b) => a.time.compareTo(b.time));

    return exms;
  }

  Color getColor(Exam exam) {
    DateTime now = DateTime.now();
    return exam.time.isBefore(now) ? Colors.red : Colors.green;
  }
}
