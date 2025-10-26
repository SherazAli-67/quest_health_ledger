import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:quest_health_ledger/src/models/foods_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FoodsProvider extends ChangeNotifier{

  final String _questFoodsKey = 'questFoods';
  final String _caloriesLimitKey = 'caloriesLimit';
  final String _foodsConsumedKey = 'foodsConsumed';


  bool _areFoodsInitialized = false;
  double _caloriesLimit = 2000;
  List<FoodsModel> _myFoods = [];
  List<FoodsModel> get myFoods => _myFoods;

  List<FoodsModel> _foodsConsumed = [];
  List<FoodsModel> get foodsConsumed {
     _foodsConsumed.sort((a, b)=> b.createdAt.compareTo(a.createdAt));
     return _foodsConsumed;
  }

  double get caloriesLimit => _caloriesLimit;
  bool get areFoodsInitialized => _areFoodsInitialized;

  double get totalFoodConsumed {
    double totalWeightConsumed = 0;
    for (var food in _foodsConsumed) {
      totalWeightConsumed += food.caloriesCount * food.countUnit;
    }
    return totalWeightConsumed;
  }
  FoodsProvider(){
    setFoodInitialized();
  }

  void setFoodInitialized()async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    final String? storedData = sharedPreferences.getString(_questFoodsKey);
    _areFoodsInitialized = storedData != null;
    if(!_areFoodsInitialized){
     await _initFoods();
    }

    _loadFoods();
    _initCaloriesLimit();
    _initFoodsConsumed();
  }

  Future<void> _initFoods()async{
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData =
    _myFoods.map((fast) => fast.toJson()).toList();
    await prefs.setString(_questFoodsKey, json.encode(encodedData));
  }

  Future<void> _loadFoods() async{
    final prefs = await SharedPreferences.getInstance();
    final String? storedData = prefs.getString(_questFoodsKey);

    // debugPrint("Stored data: $storedData");
    if (storedData != null) {
      final List<dynamic> decodedData = json.decode(storedData);
      _myFoods = decodedData.map((item) => FoodsModel.fromJson(item)).toList();
      notifyListeners();
    }
  }

  Future<void> _initFoodsConsumed() async{
    final prefs = await SharedPreferences.getInstance();
    final String? storedData = prefs.getString(_foodsConsumedKey);

    if (storedData != null) {
      final List<dynamic> decodedData = json.decode(storedData);
      _foodsConsumed = decodedData.map((item) => FoodsModel.fromJson(item)).toList();
      notifyListeners();
    }
  }

  void _initCaloriesLimit() async{
    final prefs = await SharedPreferences.getInstance();
    _caloriesLimit = prefs.getDouble(_caloriesLimitKey) ?? 2000;
    notifyListeners();
  }

  Future<void> setCaloriesLimit({required double limit})async{
    _caloriesLimit = limit;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_caloriesLimitKey, limit);
  }

  Future<void> addFoodToConsumption(FoodsModel food) async {
    _foodsConsumed.add(food);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData = _foodsConsumed.map((code) => code.toJson()).toList();
    await prefs.setString(_foodsConsumedKey, json.encode(encodedData));

    bool isExist = _myFoods.where((myFood)=> myFood.foodID == food.foodID).toList().isNotEmpty;
    if(!isExist){
      // add food to database
      _myFoods.add(food);
      notifyListeners();
      final List<Map<String, dynamic>> encodedData = _myFoods.map((code) => code.toJson()).toList();
      await prefs.setString(_questFoodsKey, json.encode(encodedData));
    }
  }

  Future<void> removeFoodFromDatabase(FoodsModel food) async {
    _myFoods.remove(food);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData = _myFoods.map((code) => code.toJson()).toList();
    await prefs.setString(_questFoodsKey, json.encode(encodedData));
  }

  Future<void> removeFoodToConsumption(FoodsModel food) async {
    _foodsConsumed.remove(food);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData = _foodsConsumed.map((code) => code.toJson()).toList();
    await prefs.setString(_foodsConsumedKey, json.encode(encodedData));
  }

  Future<void> editTheFoodConsumption(FoodsModel foodModel) async{
    int index = _foodsConsumed.indexWhere((food)=> food.foodID == foodModel.foodID);
    _foodsConsumed[index] = foodModel;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encodedData = _foodsConsumed.map((code) => code.toJson()).toList();
    await prefs.setString(_foodsConsumedKey, json.encode(encodedData));
  }

}