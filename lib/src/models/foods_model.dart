class FoodsModel {
  final int foodID;
  final String foodName;
  final int caloriesCount;

  FoodsModel({
    required this.foodID,
    required this.foodName,
    required this.caloriesCount,
  });

  // Convert a FoodsModel instance to a Map
  Map<String, dynamic> toJson() {
    return {
      'foodID': foodID,
      'foodName': foodName,
      'caloriesCount': caloriesCount,
    };
  }

  // Create a FoodsModel instance from a Map
  factory FoodsModel.fromJson(Map<String, dynamic> json) {
    return FoodsModel(
      foodID: json['foodID'] as int,
      foodName: json['foodName'] as String,
      caloriesCount: json['caloriesCount'] as int,
    );
  }
}
