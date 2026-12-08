import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/date_formatter.dart';

class ExamDetailScreen extends StatelessWidget {
  const ExamDetailScreen({super.key, required this.exam});

  final Exam exam;

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final bool isPast = exam.dateTime.isBefore(now);

    final Duration difference = isPast
        ? now.difference(exam.dateTime)
        : exam.dateTime.difference(now);
    final int days = difference.inDays;
    final int hours = difference.inHours % 24;

    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испит')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.school, size: 56),
          const SizedBox(height: 8),
          Text(
            exam.subject,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text('Датум: ${formatDate(exam.dateTime)}'),
          const SizedBox(height: 4),
          Text('Време: ${formatTime(exam.dateTime)}'),
          const SizedBox(height: 4),
          Text('Простории: ${exam.roomsLabel}'),
          const Divider(height: 32),
          Text(
            isPast ? 'Поминат пред:' : 'Преостанато време:',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text('$days дена, $hours часа', style: const TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
