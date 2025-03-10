class FastingPlanModel {
  final String fastingPlanID;
  final String fastingPlan;
  final Duration fastingDuration;

  FastingPlanModel({
    required this.fastingPlanID,
    required this.fastingPlan,
    required this.fastingDuration
  }) ;

  /// Convert the object to a Map
  Map<String, dynamic> toMap() {
    return {
      'fastingPlanID': fastingPlanID,
      'fastingPlan': fastingPlan,
      'fastingDuration': fastingDuration.inHours, // Store in hours
    };
  }

  /// Create an object from a Map
  factory FastingPlanModel.fromMap(Map<String, dynamic> map) {
    return FastingPlanModel(
      fastingPlanID: map['fastingPlan'] ?? '',
      fastingPlan: map['fastingPlan'] ?? '',
      fastingDuration: map['fastingDuration']
    );
  }
}