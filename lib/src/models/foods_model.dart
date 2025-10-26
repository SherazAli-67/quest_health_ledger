class FoodsModel {
  final int foodID;
  final String foodName;
  final int caloriesCount;
  final DateTime createdAt;
  final double countUnit;

  FoodsModel({
    required this.foodID,
    required this.foodName,
    required this.caloriesCount,
    required this.createdAt,
    this.countUnit = 1.0,
  });

  // Convert a FoodsModel object to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'foodID': foodID,
      'foodName': foodName,
      'caloriesCount': caloriesCount,
      'createdAt': createdAt.toIso8601String(),
      'countUnit' : countUnit
    };
  }

  // Create a FoodsModel object from a JSON map
  factory FoodsModel.fromJson(Map<String, dynamic> json) {
    return FoodsModel(
      foodID: json['foodID'],
      foodName: json['foodName'],
      caloriesCount: json['caloriesCount'],
      createdAt: json['createdAt'] == null ? DateTime.now() : DateTime.parse(json['createdAt']),
      countUnit: json['countUnit'] ?? 1
    );
  }
}