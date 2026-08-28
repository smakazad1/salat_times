import 'package:intl/intl.dart';

class SalatTimes {
  DateTime? targetTime;
  DateTime? sehriTime;
  DateTime? bufferTime;
  String? sehriftar;
  String? status;
  bool? currentStat;

  String formattedDate(DateTime now, String date) {
    if (DateFormat('yyyy/MM/dd').format(now) == date) {
      switch (int.parse(DateFormat('dd').format(now))) {
        case 1:
          return DateFormat('d\'st\' MMM yyyy - h:mm a').format(now);
        case 2:
          return DateFormat('d\'nd\' MMM yyyy - h:mm a').format(now);
        case 3:
          return DateFormat('d\'rd\' MMM yyyy - h:mm a').format(now);
        default:
          return DateFormat('d\'th\' MMM yyyy - h:mm a').format(now);
      }
    } else {
      return DateFormat(
        'd MMMM - yyyy',
      ).format(DateFormat('yyyy/MM/dd').parse(date));
    }
  }

  void appStatus(Map item, String date) {
    final String time = item['time'] ?? '';
    final String ampm = item['ampm'] ?? 'AM';
    final String dateTime = '$date $time $ampm';
    targetTime = DateFormat('yyyy/MM/dd hh:mm a').parse(dateTime);
    sehriTime = targetTime!.add(const Duration(hours: -2));
    bufferTime = targetTime!.add(const Duration(minutes: -90));
    if (ampm == 'AM') {
      sehriftar = item['sehri'] ?? '';
    } else {
      sehriftar = item['status'] ?? '';
    }
    status = item['status'] ?? '';
    currentStat = item['current'];
  }
}
