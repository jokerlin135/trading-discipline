import 'package:intl/intl.dart';

String formatCountdown(int totalSeconds) {
  final minutes = totalSeconds ~/ 60;
  final seconds = totalSeconds % 60;
  return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
}

String formatTimeLabel(int hour, int minute) {
  final date = DateTime(2026, 1, 1, hour, minute);
  return DateFormat.Hm('vi').format(date);
}

String formatShortTimestamp(DateTime dateTime) {
  return DateFormat('HH:mm • dd/MM', 'vi').format(dateTime);
}
