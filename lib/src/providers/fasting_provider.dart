import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FastingProvider extends ChangeNotifier {
  static const String _fastingKey = 'fastingList';
  static const String _startingTimeKey = 'fastStartingTime';
  static const String _endingTimeKey = 'fastEndingTime';
  static const String _selectedFastingPlanKey = 'selectedPlan';
  static const _isRemainingTimeSelectedKey = 'isRemainingTimeSelected';
  static const _expandedStateKey = 'expandedState';

  Map<String, bool> _expandedState = {};

  bool isExpanded(String monthKey) => _expandedState[monthKey] ?? false;

  List<FastModel> _fastingLedgerList = [];
  DateTime? _startingTime;
  DateTime? _endingTime;
  String _selectedPlan = '16:8';
  bool _isRemainingTimeSelectedValue = true;
  List<FastModel> get fastingLedgerList => _fastingLedgerList;
  DateTime? get startingTime => _startingTime;
  DateTime? get endingTime => _endingTime;
  String get selectedPlan => _selectedPlan;
  bool get isRemainingTimeSelected => _isRemainingTimeSelectedValue;

  FastingProvider() {
    _initFastingData();
  }

  Future<void> addFastToLedger(FastModel fastModel) async {

    _fastingLedgerList.add(fastModel);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData =
    _fastingLedgerList.map((fast) => fast.toJson()).toList();
    // debugPrint("Updated the fasting: ${jsonEncode(encodedData)}");
    await prefs.setString(_fastingKey, json.encode(encodedData));
  }

  Future<void> removeFastFromLedgers(FastModel fast) async {
    _fastingLedgerList.remove(fast);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData =
    _fastingLedgerList.map((fast) => fast.toJson()).toList();
    await prefs.setString(_fastingKey, json.encode(encodedData));
  }

  Future<void> endFast(FastModel endedFast) async {
    final prefs = await SharedPreferences.getInstance();
    int index = _fastingLedgerList.indexWhere((fast)=> fast.fastID == endedFast.fastID);
    _fastingLedgerList[index] = endedFast;
    final List<Map<String, dynamic>> encodedData =
    _fastingLedgerList.map((fast) => fast.toJson()).toList();
    // debugPrint("Updated the fasting: ${jsonEncode(encodedData)}");
    await prefs.setString(_fastingKey, json.encode(encodedData));
  }

  List<FastModel> get completedFastList {
    return fastingLedgerList.where((fast)=> fast.status != 'running').toList();
  }

  Future<void> setStartTime(DateTime dateTime) async {
    _startingTime = dateTime;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_startingTimeKey, dateTime.toIso8601String());
  }

  Future<void> setEndTime(DateTime dateTime) async {
    _endingTime = dateTime;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_endingTimeKey, _endingTime!.toIso8601String());
  }

  Future<void> resetStartAndEndTime() async {
    _startingTime = null;
    _endingTime = null;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_startingTimeKey,);
    await prefs.remove(_endingTimeKey,);
  }


  Future<void> _initFastingData()async{
    final prefs = await SharedPreferences.getInstance();
    _selectedPlan =  prefs.getString(_selectedFastingPlanKey) ?? '16:8';
    _isRemainingTimeSelectedValue = prefs.getBool(_isRemainingTimeSelectedKey) ?? true;
    _startingTime = prefs.getString(_startingTimeKey) != null
        ? DateTime.parse(prefs.getString(_startingTimeKey)!)
        : DateTime.now();

    _endingTime = prefs.getString(_endingTimeKey) != null
        ? DateTime.parse(prefs.getString(_endingTimeKey)!)
        : DateTime.now();

    final String? storedData = prefs.getString(_fastingKey);

    // debugPrint("Stored data: $storedData");
    if (storedData != null) {
      final List<dynamic> decodedData = json.decode(storedData);
      _fastingLedgerList = decodedData.map((item) => FastModel.fromJson(item)).toList();
    }
    _loadExpandedState();
    notifyListeners();
  }

  Future<void> updateSelectedFastingPlan({required String fastingPlan})async{
    _selectedPlan = fastingPlan;
    //Updating the current running fast
    List<FastModel> currentRunningFast = _fastingLedgerList.where((fast)=> fast.status == 'running').toList();
    if(currentRunningFast.isNotEmpty){
      DateTime updatedEndDateTime = currentRunningFast.first.startDateTime.add(const Duration(hours: 12));
      /*Duration duration = DateTime.now().difference(currentRunningFast.first.startDateTime);
      updatedEndDateTime = updatedEndDateTime.subtract(duration);*/
      FastModel updatedFast = FastModel(
          fastID: currentRunningFast.first.fastID,
          startDateTime: currentRunningFast.first.startDateTime,
          endDateTime: updatedEndDateTime,
          status: 'running');

      int index = currentRunningFast.indexWhere((fast)=> fast.fastID == updatedFast.fastID);
      _fastingLedgerList[index] = updatedFast;
      _endingTime = updatedEndDateTime;

    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_selectedFastingPlanKey, fastingPlan);
    prefs.setString(_endingTimeKey, _endingTime!.toIso8601String());
  }

  Future<void> toggleRemainingWidget()async{
    _isRemainingTimeSelectedValue = !_isRemainingTimeSelectedValue;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_isRemainingTimeSelectedKey, _isRemainingTimeSelectedValue);
  }

  void toggleMonth(String monthKey) {
    _expandedState[monthKey] = !_expandedState[monthKey]!;
    notifyListeners();
  }

  Future<void> _loadExpandedState() async {
    final prefs = await SharedPreferences.getInstance();
    _expandedState = Map<String, bool>.from(
      jsonDecode(prefs.getString(_expandedStateKey) ?? '{}'),
    );
  }

  Future<void> _saveExpandedState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_expandedStateKey, jsonEncode(_expandedState));
  }

  void toggleExpanded(String monthKey) {
    _expandedState[monthKey] = !(_expandedState[monthKey] ?? false);
    notifyListeners();
    _saveExpandedState();
  }
}
