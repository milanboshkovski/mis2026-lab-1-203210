import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/date_formatter.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({super.key, required this.exam, required this.onTap});

  final Exam exam;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: exam.isPast ? Colors.grey.shade300 : Colors.indigo.shade100,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.school),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.subject,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
              const SizedBox(height: 8),
              _infoRow(Icons.calendar_today, formatDate(exam.dateTime)),
              _infoRow(Icons.schedule, formatTime(exam.dateTime)),
              _infoRow(Icons.meeting_room, exam.roomsLabel),
            ],
          ),
        ),
      ),
    );
  }


  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
