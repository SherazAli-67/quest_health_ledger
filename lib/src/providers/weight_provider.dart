import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:quest_health_ledger/src/models/weight_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WeightProvider extends ChangeNotifier{

  final String _weightGoalKey = 'weightGoal';
  final String _weightConsumedKey = 'weightConsumed';

  int _weightGoal = 0;

  List<WeightModel> _weightConsumed = [];
  List<WeightModel> get weightConsumed {
     _weightConsumed.sort((a, b)=> b.dateTime.compareTo(a.dateTime));
     return _weightConsumed;
  }
  
  int get totalWeightConsumed {
    int totalWeightConsumed = 0;
    for (var weight in _weightConsumed) {
      totalWeightConsumed += weight.weight;
    }
    return totalWeightConsumed;
  }

  int get weightGoal => _weightGoal;

  WeightProvider(){
    _initWeightLedger();
  }

  Future<void> addWeightToConsumption(int weight) async {
    String weightID = DateTime.now().microsecondsSinceEpoch.toString();
    DateTime dateTime = DateTime.now();
    WeightModel weightModel = WeightModel(weight: weight, weightID: weightID, dateTime: dateTime);
    _weightConsumed.add(weightModel);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData = _weightConsumed.map((code) => code.toJson()).toList();
    await prefs.setString(_weightConsumedKey, json.encode(encodedData));
  }

  Future<void> removeWeightFromConsumption(WeightModel weight) async {
    _weightConsumed.remove(weight);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData = _weightConsumed.map((code) => code.toJson()).toList();
    await prefs.setString(_weightConsumedKey, json.encode(encodedData));
  }

  void _initWeightLedger()async{
   /* SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    final String? storedData = sharedPreferences.getString(_questWeightKey);
    _areFoodsInitialized = storedData != null;
    if(!_areFoodsInitialized){
     await _initFoods();
    }*/

    _initWeightGoal();
    _initWeightConsumed();
  }


  Future<void> _initWeightConsumed() async{
    final prefs = await SharedPreferences.getInstance();
    final String? storedData = prefs.getString(_weightConsumedKey);

    if (storedData != null) {
      final List<dynamic> decodedData = json.decode(storedData);
      _weightConsumed = decodedData.map((item) => WeightModel.fromJson(item)).toList();
      notifyListeners();
    }
  }

  void _initWeightGoal() async{
    final prefs = await SharedPreferences.getInstance();
    _weightGoal = prefs.getInt(_weightGoalKey) ?? 0;
    notifyListeners();
  }

  Future<void> setWeightGoal({required int weight})async{
    _weightGoal = weight;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_weightGoalKey, weight);
  }

}