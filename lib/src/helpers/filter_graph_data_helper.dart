import '../models/fast_model.dart';

class FilterGraphDataHelper{
  List<FastModel> filterByYear(List<FastModel> fastingList, int year) {
    return fastingList.where((fast) => fast.startDateTime.year == year).toList();
  }

  static List<FastModel> filterByMonth(List<FastModel> fastingList, int year, int month) {
    return fastingList.where((fast) =>
    fast.startDateTime.year == year &&
        fast.startDateTime.month == month
    ).toList();
  }

  List<FastModel> filterByWeek(List<FastModel> fastingList, DateTime startOfWeek) {
    DateTime endOfWeek = startOfWeek.add(const Duration(days: 6));
    return fastingList.where((fast) =>
    fast.startDateTime.isAfter(startOfWeek.subtract(const Duration(days: 1))) &&
        fast.startDateTime.isBefore(endOfWeek.add(const Duration(days: 1)))
    ).toList();
  }


  static String calculateTotalFasting(List<FastModel> fastingList) {
    Duration totalDuration = Duration.zero;

    for (var fast in fastingList) {
      // Calculate the duration of each fast
      Duration fastDuration = fast.endDateTime.difference(fast.startDateTime);
      // Add the duration to the total
      totalDuration += fastDuration;
    }

    return '${totalDuration.inHours}:${totalDuration.inMinutes %60} Hrs';
  }
}