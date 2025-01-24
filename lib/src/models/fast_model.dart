class FastModel {
  final String fastID;
  final DateTime startDateTime;
  final DateTime endDateTime;
  final String status;

  FastModel({
    required this.fastID,
    required this.startDateTime,
    required this.endDateTime,
    required this.status,
  });

  // Convert a FastModel instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'fastID': fastID,
      'startDateTime': startDateTime.toIso8601String(),
      'endDateTime': endDateTime.toIso8601String(),
      'status': status,
    };
  }

  // Create a FastModel instance from a JSON map
  factory FastModel.fromJson(Map<String, dynamic> json) {
    return FastModel(
      fastID: json['fastID'] as String,
      startDateTime: DateTime.parse(json['startDateTime'] as String),
      endDateTime: DateTime.parse(json['endDateTime'] as String),
      status: json['status'] as String,
    );
  }

  /// Helper method to calculate remaining time
  Duration get remainingTime {
    final now = DateTime.now();
    return now.isBefore(endDateTime) ? endDateTime.difference(now) : Duration.zero;
  }
}