class FastingHelper {
  static Duration getFastingDuration(String fastingPlan) {
    List<String> parts = fastingPlan.split(":");
    if (parts.length != 2) {
      throw ArgumentError("Invalid fasting plan format. Use 'X:Y' format.");
    }

    int fastingHours = int.tryParse(parts[0]) ?? 0;
    int eatingHours = int.tryParse(parts[1]) ?? 0;

    if (fastingHours + eatingHours != 24) {
      throw ArgumentError("Invalid fasting plan. The sum of fasting and eating hours must be 24.");
    }

    return Duration(hours: fastingHours);
  }

  Duration getEatingDuration(String fastingPlan) {
    List<String> parts = fastingPlan.split(":");
    if (parts.length != 2) {
      throw ArgumentError("Invalid fasting plan format. Use 'X:Y' format.");
    }

    int eatingHours = int.tryParse(parts[1]) ?? 0;
    return Duration(hours: eatingHours);
  }

  static Duration calculateRemainingTime(DateTime startDateTime, Duration fastingDuration) {
    DateTime endDateTime = startDateTime.add(fastingDuration);
    return endDateTime.difference(DateTime.now());
  }
}