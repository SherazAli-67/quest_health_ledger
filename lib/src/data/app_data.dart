import 'package:quest_health_ledger/src/models/foods_model.dart';

class AppData {
  static final Map<String, List<Map<String, String>>> ledgerGroupedData = {
    "November, 2023": [
      {"date": "Nov 7, 2023", "time": "16:33"},
      {"date": "Nov 8, 2023", "time": "14:33"},
      {"date": "Nov 10, 2023", "time": "13:33"},
      {"date": "Nov 11, 2023", "time": "16:33"},
      {"date": "Nov 12, 2023", "time": "10:11"},
      {"date": "Nov 13, 2023", "time": "16:33"},
      {"date": "Nov 14, 2023", "time": "16:33"},
    ],
    "October, 2023": [
      {"date": "Oct 7, 2023", "time": "16:33"},
      {"date": "Oct 8, 2023", "time": "14:33"},
    ],
    "September, 2023": [],
  };

  static  List<FoodsModel> get getFoodsList {
    return [
      FoodsModel(foodID: 1, foodName: "Espresso", caloriesCount: 50, createdAt: DateTime.now()),
      FoodsModel(foodID: 2, foodName: "Soda", caloriesCount: 85, createdAt: DateTime.now()),
      FoodsModel(foodID: 3, foodName: "Five Guys Burger", caloriesCount: 785, createdAt: DateTime.now()),
      FoodsModel(foodID: 4, foodName: "Taco", caloriesCount: 200, createdAt: DateTime.now()),
      FoodsModel(foodID: 1, foodName: "Steak", caloriesCount: 85, createdAt: DateTime.now()),
      FoodsModel(foodID: 2, foodName: "Salad", caloriesCount: 200, createdAt: DateTime.now()),
      FoodsModel(foodID: 3, foodName: "Egg", caloriesCount: 785, createdAt: DateTime.now()),
    ];
  }

  static int getServingCount({required FoodsModel food}) {
    FoodsModel foodFromDB = getFoodsList.firstWhere((dbFood)=> dbFood.foodName == food.foodName);
    double result =  food.caloriesCount / foodFromDB.caloriesCount;
    return result.ceil();
  }
/*  static List<Map<String, dynamic>> ledgerList = [
    {
      "date": DateTime(2024, 2, 1),
      "food": [
        FoodsModel(foodID: 1, foodName: "Espresso", caloriesCount: 50),
        FoodsModel(foodID: 4, foodName: "Taco", caloriesCount: 200),
      ],
    },
    {
      "date": DateTime(2024, 2, 2),
      "food": [
        FoodsModel(foodID: 2, foodName: "Soda", caloriesCount: 85),
        FoodsModel(foodID: 5, foodName: "Steak", caloriesCount: 85),
        FoodsModel(foodID: 7, foodName: "Egg", caloriesCount: 785),
      ],
    },
    {
      "date": DateTime(2024, 2, 3),
      "food": [
        FoodsModel(foodID: 3, foodName: "Five Guys Burger", caloriesCount: 785),
        FoodsModel(foodID: 6, foodName: "Salad", caloriesCount: 200),
      ],
    },
    {
      "date": DateTime(2024, 2, 4),
      "food": [
        FoodsModel(foodID: 1, foodName: "Espresso", caloriesCount: 50),
        FoodsModel(foodID: 2, foodName: "Soda", caloriesCount: 85),
        FoodsModel(foodID: 3, foodName: "Five Guys Burger", caloriesCount: 785),
      ],
    },
  ];*/
}