import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FastingProvider extends ChangeNotifier {
  static const String _fastingKey = 'fastingList';

  List<FastModel> _fastingList = [];
  List<FastModel> get fastingList => _fastingList;

  FastingProvider() {
    _loadFastingList();
  }

  Future<void> _loadFastingList() async {
    final prefs = await SharedPreferences.getInstance();
    final String? storedData = prefs.getString(_fastingKey);

    if (storedData != null) {
      final List<dynamic> decodedData = json.decode(storedData);
      _fastingList =
          decodedData.map((item) => FastModel.fromJson(item)).toList();
      notifyListeners();
    }
  }

  Future<void> addToFastingList(FastModel fastModel) async {

    _fastingList.add(fastModel);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData =
    _fastingList.map((fast) => fast.toJson()).toList();
    await prefs.setString(_fastingKey, json.encode(encodedData));
  }
  Future<void> removeScannedCode(FastModel fast) async {
    _fastingList.remove(fast);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData =
    _fastingList.map((fast) => fast.toJson()).toList();
    await prefs.setString(_fastingKey, json.encode(encodedData));
  }
}
