import 'package:quest_health_ledger/src/models/foods_model.dart';
import 'package:quest_health_ledger/src/models/weight_model.dart';

import '../models/fast_model.dart';

class FilterGraphDataHelper{
  static List<FastModel> filterFastByYear(List<FastModel> fastingList,) {
    return fastingList.where((fast) =>
    fast.startDateTime.year == DateTime.now().year &&
        fast.startDateTime.month == DateTime.now().month
    ).toList();
  }

  static List<FastModel> filterFastByMonth(List<FastModel> foods,) {
    return foods.where((food) =>
    food.startDateTime.year == DateTime.now().year && food.startDateTime.month == DateTime.now().month
    ).toList();
  }

  static List<FastModel> filterFastByWeek(List<FastModel> fastingList, ) {
    DateTime startOfWeek = DateTime.now();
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

  static List<FoodsModel> filterFoodByYear(List<FoodsModel> foods,) {
    return foods.where((food) => food.createdAt.year == DateTime.now().year).toList();
  }

  static List<FoodsModel> filterFoodByMonth(List<FoodsModel> foods,) {
    return foods.where((food) =>
    food.createdAt.year == DateTime.now().year && food.createdAt.month == DateTime.now().month
    ).toList();
  }

  static List<FoodsModel> filterFoodsByWeek(List<FoodsModel> fastingList, ) {
    DateTime startOfWeek = DateTime.now();
    DateTime endOfWeek = startOfWeek.add(const Duration(days: 6));
    return fastingList.where((fast) =>
    fast.createdAt.isAfter(startOfWeek.subtract(const Duration(days: 1))) &&
        fast.createdAt.isBefore(endOfWeek.add(const Duration(days: 1)))
    ).toList();
  }

  static List<WeightModel> filterWeightByYear(List<WeightModel> weightLedgers,) {
    return weightLedgers.where((food) => food.dateTime.year == DateTime.now().year).toList();
  }

  static List<WeightModel> filterWeightByMonth(List<WeightModel> weightLedgers,) {
    return weightLedgers.where((food) =>
    food.dateTime.year == DateTime.now().year && food.dateTime.month == DateTime.now().month
    ).toList();
  }

  static List<WeightModel> filterWeightByWeek(List<WeightModel> fastingList, ) {
    DateTime startOfWeek = DateTime.now();
    DateTime endOfWeek = startOfWeek.add(const Duration(days: 6));
    return fastingList.where((fast) =>
    fast.dateTime.isAfter(startOfWeek.subtract(const Duration(days: 1))) &&
        fast.dateTime.isBefore(endOfWeek.add(const Duration(days: 1)))
    ).toList();
  }

}