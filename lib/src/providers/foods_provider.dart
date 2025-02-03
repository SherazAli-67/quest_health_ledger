import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:quest_health_ledger/src/data/app_data.dart';
import 'package:quest_health_ledger/src/models/foods_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FoodsProvider extends ChangeNotifier{

  final String _questFoodsKey = 'questFoods';

  final bool _areFoodsInitialized = false;
  List<FoodsModel> _myFoods = [];

  List<FoodsModel> get myFoods => _myFoods;

  bool get areFoodsInitialized => _areFoodsInitialized;
  FoodsProvider(){
    setFoodInitialized();
  }
  void setFoodInitialized()async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    bool areFoodsInitialized = sharedPreferences.getBool(_questFoodsKey) ?? false;
    if(!areFoodsInitialized){
     await _initFoods();
    }else{
      _loadFoods();
    }
  }

  Future<void> _initFoods()async{
    _myFoods =  AppData.getFoodsList;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData =
    _myFoods.map((fast) => fast.toJson()).toList();
    // debugPrint("Updated the fasting: ${jsonEncode(encodedData)}");
    await prefs.setString(_questFoodsKey, json.encode(encodedData));
  }

  void _loadFoods() async{
    final prefs = await SharedPreferences.getInstance();
    final String? storedData = prefs.getString(_questFoodsKey);

    // debugPrint("Stored data: $storedData");
    if (storedData != null) {
      final List<dynamic> decodedData = json.decode(storedData);
      _myFoods = decodedData.map((item) => FoodsModel.fromJson(item)).toList();
      notifyListeners();
    }
  }
}