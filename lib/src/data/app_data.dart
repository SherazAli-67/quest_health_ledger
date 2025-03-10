class AppData {
 static final List<String> _fastingPlans = [
    "12:12", "13:11", "14:10", "15:9",
    "16:8", "17:7", "18:6", "19:5",
    "20:4", "21:3", "22:2", "23:1"
  ];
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

  static List<String> get fastingPlans {
    return _fastingPlans;
  }
}