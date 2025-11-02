import 'package:intl/intl.dart';

class DateFormatter {
  static String formatDates(String startDateStr, String endDateStr) {
    try {
      final startDate = DateFormat('dd-MM-yyyy').parse(startDateStr);
      final endDate = DateFormat('dd-MM-yyyy').parse(endDateStr);
      final nights = endDate.difference(startDate).inDays;
      
      final formattedStart = DateFormat('MMM dd', 'en_US').format(startDate);
      final formattedEnd = DateFormat('MMM dd, yyyy', 'en_US').format(endDate);
      
      return '$nights Nights ($formattedStart - $formattedEnd)';
    } catch (e) {
      try {
        final startDate = DateFormat('dd-MM-yyyy').parse(startDateStr);
        final endDate = DateFormat('dd-MM-yyyy').parse(endDateStr);
        final nights = endDate.difference(startDate).inDays;
        final formattedStart = DateFormat('MMM dd', 'en_US').format(startDate);
        final formattedEnd = DateFormat('MMM dd, yyyy', 'en_US').format(endDate);
        return '$nights Nights ($formattedStart - $formattedEnd)';
      } catch (_) {
        return '$startDateStr - $endDateStr';
      }
    }
  }
}

