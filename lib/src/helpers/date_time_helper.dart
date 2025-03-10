import 'package:intl/intl.dart';

class DateTimeHelper {
  static String getLedgerFastDate(DateTime endDateTime){
    DateFormat dateFormat = DateFormat('MMM d, yyyy');
    return dateFormat.format(endDateTime);
  }

  static String getFastDate(DateTime endDateTime){
    DateFormat dateFormat = DateFormat('MMM d');
    return dateFormat.format(endDateTime);
  }

  static DateTime getDateTimeFromString(String timeString) {
    // Get today's date
    DateTime now = DateTime.now();

    // Split timeString (format: hour:minutes:AM/PM)
    List<String> parts = timeString.split(':');
    if (parts.length < 3) return now; // Return current time if format is invalid

    int hour = int.parse(parts[0]);
    int minutes = int.parse(parts[1]);
    String period = parts[2].toUpperCase(); // Ensure consistency in AM/PM

    // Convert to 24-hour format
    if (period == "PM" && hour != 12) {
      hour += 12;
    } else if (period == "AM" && hour == 12) {
      hour = 0; // Midnight case
    }

    // Return DateTime object with today's date
    return DateTime(now.year, now.month, now.day, hour, minutes);
  }

  static String getStartTimeFromDate(DateTime dateTime){
    int hour = dateTime.hour;
    int minutes = dateTime.minute;
    String period = hour >= 12 ? "PM" : "AM";

    // Convert to 12-hour format
    hour = hour % 12;
    if (hour == 0) hour = 12; // 0 should be converted to 12 (midnight/noon)

    // Format minutes to always have two digits
    String formattedMinutes = minutes.toString().padLeft(2, '0');

    return "$hour:$formattedMinutes $period";
  }
}