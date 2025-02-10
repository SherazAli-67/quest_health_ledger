class WeightModel {
  final String weightID;
  final int weight;
  final DateTime dateTime;

  WeightModel({
    required this.weightID,
    required this.dateTime,
    required this.weight,
  });

  // Convert a FastModel instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'weightID': weightID,
      'dateTime': dateTime.toIso8601String(),
      'weight': weight,
    };
  }

  // Create a FastModel instance from a JSON map
  factory WeightModel.fromJson(Map<String, dynamic> json) {
    return WeightModel(
      weightID: json['weightID'] as String,
      dateTime: DateTime.parse(json['startDateTime'] as String),
      weight: json['weight'] ?? 200
    );
  }
}