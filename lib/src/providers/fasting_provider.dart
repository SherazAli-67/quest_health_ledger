import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FastingProvider extends ChangeNotifier {
  static const String _fastingKey = 'fastingList';
  static const String _startingTimeKey = 'fastStartingTime';
  static const String _endingTimeKey = 'fastEndingTime';

  List<FastModel> _fastingList = [];
  String _startingTime = '';
  String _endingTime = '';
  List<FastModel> get fastingList => _fastingList;
  String get startingTime => _startingTime;
  String get endingTime => _endingTime;

  FastingProvider() {
    _loadFastingList();
    _loadStartEndTime();
  }

  Future<void> _loadFastingList() async {
    final prefs = await SharedPreferences.getInstance();
    final String? storedData = prefs.getString(_fastingKey);

    // debugPrint("Stored data: $storedData");
    if (storedData != null) {
      final List<dynamic> decodedData = json.decode(storedData);
      _fastingList = decodedData.map((item) => FastModel.fromJson(item)).toList();
      notifyListeners();
    }
  }

  void _loadStartEndTime() async{
    final prefs = await SharedPreferences.getInstance();
    _startingTime =  prefs.getString(_startingTimeKey) ?? '';
    _endingTime =  prefs.getString(_endingTimeKey) ?? '';
    debugPrint("Start time found: $_startingTime, Ending Time: $_endingTime");
    notifyListeners();
  }

  Future<void> addToFastingList(FastModel fastModel) async {

    _fastingList.add(fastModel);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData =
    _fastingList.map((fast) => fast.toJson()).toList();
    // debugPrint("Updated the fasting: ${jsonEncode(encodedData)}");
    await prefs.setString(_fastingKey, json.encode(encodedData));
  }

  Future<void> removeFast(FastModel fast) async {
    _fastingList.remove(fast);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData =
    _fastingList.map((fast) => fast.toJson()).toList();
    await prefs.setString(_fastingKey, json.encode(encodedData));
  }

  Future<void> endFast(FastModel endedFast) async {
    final prefs = await SharedPreferences.getInstance();
    int index = _fastingList.indexWhere((fast)=> fast.fastID == endedFast.fastID);
    _fastingList[index] = endedFast;
    final List<Map<String, dynamic>> encodedData =
    _fastingList.map((fast) => fast.toJson()).toList();
    // debugPrint("Updated the fasting: ${jsonEncode(encodedData)}");
    await prefs.setString(_fastingKey, json.encode(encodedData));
  }

  List<FastModel> get completedFastList {
    return fastingList.where((fast)=> fast.status != 'running').toList();
  }

  Future<void> setStartTime({required int hour, required int minutes, required String selectedPeriod}) async {
    _startingTime = '$hour:$minutes:$selectedPeriod';
    notifyListeners();


    final prefs = await SharedPreferences.getInstance();
    bool result = await prefs.setString(_startingTimeKey, _startingTime);
    debugPrint("Start time set: $_startingTime, Result: $result");
  }

  Future<void> setEndTime({required int hour, required int minutes,  required String selectedPeriod}) async {
    _endingTime = '$hour:$minutes:$selectedPeriod';
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    bool result = await prefs.setString(_endingTimeKey, _endingTime);

    debugPrint("End time set: $_endingTime, Result: $result");
  }
}
