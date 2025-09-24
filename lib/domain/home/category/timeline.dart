class TimelineEvent {
  final String work;
  final String time;
  final bool isActive;
  final String? date;

  TimelineEvent( {
    required this.work,
    required this.time,
    this.isActive = false,
    this.date,
  });
}
