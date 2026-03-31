import 'package:intl/intl.dart';

class DateHelper {
  static String formatDateTime(String dateTimeString) {
    try {
      DateTime dateTime = DateTime.parse(dateTimeString);
      String formattedDate = DateFormat('dd MMM yyyy').format(dateTime);
      String formattedTime = DateFormat('h:mm a').format(dateTime);
      return "$formattedDate, $formattedTime";
    } catch (e) {
      try {
        if (dateTimeString.contains(' ')) {
          String datePart = dateTimeString.split(' ')[0];
          DateTime date = DateTime.parse(datePart);
          return DateFormat('dd MMM yyyy').format(date);
        }
      } catch (_) {}
      return dateTimeString;
    }
  }

  static String formatTime(String time) {
    double t = double.tryParse(time) ?? 0;
    int hour = t.floor();
    int minute = ((t - hour) * 60).round();
    String period = hour >= 12 ? "PM" : "AM";
    int displayHour = hour % 12;
    if (displayHour == 0) displayHour = 12;
    return minute == 0
        ? "$displayHour $period"
        : "$displayHour:${minute.toString().padLeft(2, '0')} $period";
  }

  static ({String day, String month, String weekday, String year}) parseConsultationDate(String rawDate) {
    DateTime parsedDate;
    try {
      parsedDate = DateTime.parse(rawDate);
    } catch (e) {
      try {
        List<String> parts = rawDate.split('-');
        if (parts.length == 3 && parts[0].length == 2) {
          parsedDate = DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
        } else {
          parsedDate = DateTime.now();
        }
      } catch (_) {
        parsedDate = DateTime.now();
      }
    }
    return (
      day: DateFormat('dd').format(parsedDate),
      month: DateFormat('MMM').format(parsedDate),
      year: DateFormat('yyyy').format(parsedDate),
      weekday: DateFormat('EEE').format(parsedDate)
    );
  }
}