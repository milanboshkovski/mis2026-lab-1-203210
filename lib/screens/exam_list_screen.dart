import 'package:material_ui/material_ui.dart';

import '../data/exam_data.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exams_count_badge.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key, required this.indexNumber});

  final String indexNumber;

  @override
  Widget build(BuildContext context) {

    final List<Exam> exams = [...sampleExams];

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(title: Text('Распоред за испити - $indexNumber')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final Exam exam = exams[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: ExamCard(
              exam: exam,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExamDetailScreen(exam: exam),
                  ),
                );
              },
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ExamsCountBadge(count: exams.length),
      ),
    );
  }
}
