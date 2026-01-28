enum ConsultationType { video, audio, chat }

class ConsultationItem {
  final String name;
  final String time;
  final String duration;
  final String amount;
  final String rate;
  final ConsultationType type;

  const ConsultationItem({
    required this.name,
    required this.time,
    required this.duration,
    required this.amount,
    required this.rate,
    required this.type,
  });
}
