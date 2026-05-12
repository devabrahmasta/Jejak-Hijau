


import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {



  String toIndonesianDate() =>
      DateFormat('d MMMM yyyy', 'id').format(this);


  String toIndonesianDateTime() =>
      DateFormat('d MMMM yyyy, HH:mm', 'id').format(this);


  String toApiDate() => DateFormat('yyyy-MM-dd').format(this);


  String toApiDateTime() => toUtc().toIso8601String();


  String toNdviChartLabel() => DateFormat("MMM ''yy", 'id').format(this);




  String toRelativeTime() {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inSeconds < 60) {
      return 'baru saja';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} menit lalu';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} jam lalu';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} hari lalu';
    } else {
      return toIndonesianDate();
    }
  }



  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  bool get isThisYear => year == DateTime.now().year;


  DateTime get startOfDay => DateTime(year, month, day);


  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);


  static List<DateTime> lastNMonths(int n) {
    final now = DateTime.now();
    return List.generate(n, (i) {
      final month = now.month - i;
      final year = now.year + (month <= 0 ? -1 : 0);
      final adjustedMonth = month <= 0 ? month + 12 : month;
      return DateTime(year, adjustedMonth);
    }).reversed.toList();
  }
}

extension NullableDateTimeExtension on DateTime? {
  bool get isNullOrPast {
    if (this == null) return true;
    return this!.isBefore(DateTime.now());
  }
}
