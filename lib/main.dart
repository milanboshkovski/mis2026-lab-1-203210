import 'package:material_ui/material_ui.dart';

import 'screens/exam_list_screen.dart';

void main() {
  runApp(const ExamScheduleApp());
}

class ExamScheduleApp extends StatelessWidget {
  const ExamScheduleApp({super.key});


  static const String indexNumber = '203210';

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      home: ExamListScreen(indexNumber: indexNumber),
    );
  }
}
