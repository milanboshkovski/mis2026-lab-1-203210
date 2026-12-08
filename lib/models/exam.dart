class Exam {
  const Exam({
    required this.subject,
    required this.dateTime,
    required this.rooms,
  });

  final String subject;
  final DateTime dateTime;
  final List<String> rooms;


  bool get isPast => dateTime.isBefore(DateTime.now());

  String get roomsLabel => rooms.join(', ');
}
