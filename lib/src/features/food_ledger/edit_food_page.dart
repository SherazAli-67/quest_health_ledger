import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/models/foods_model.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/widgets/cancel_save_btn.dart';
import 'package:quest_health_ledger/src/widgets/title_row_widget.dart';
import '../../providers/theme_service_provider.dart';
import '../../res/app_colors.dart';
import '../../res/app_strings.dart';
import '../../utils/utils.dart';

class EditFoodPage extends StatefulWidget{
  const EditFoodPage({super.key, required this.food});
  final FoodsModel food;
  @override
  State<EditFoodPage> createState() => _EditFoodPageState();
}

class _EditFoodPageState extends State<EditFoodPage> {
  late TextEditingController _servingCountController;
  late TextEditingController _foodNameController;
  late TextEditingController _caloriesController;
  int? foodID;
  @override
  void initState() {
    _servingCountController = TextEditingController(text: '${widget.food.countUnit}x');
    _foodNameController = TextEditingController(text: widget.food.foodName);
    _caloriesController = TextEditingController(text: '${widget.food.caloriesCount}');
    super.initState();
  }

  @override
  void dispose() {
    _servingCountController.dispose();
    _foodNameController.dispose();
    _caloriesController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color primaryBgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    Color textIconColor = isDarkTheme ? Colors.white : Colors.black;
    Color dividerColor = isDarkTheme ? AppColors.dividerColor : AppColors.dividerColorWhite;
    return Scaffold(
      backgroundColor: isDarkTheme ? Colors.black : Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              const TitleRowWidget(pageTitle: "EDIT FOOD", title: "QUEST*",),
              const SizedBox(height: 10,),
              _buildFoodDetailsWidget(primaryBgColor, textIconColor, dividerColor),
              const SizedBox(height: 10,),
              CancelSaveButton(isDarkTheme: isDarkTheme, onSaveTap: _onSaveTap),
            ])),
      ),
    );
  }

  void _onSaveTap(){
    double count =1;
    String foodName = _foodNameController.text.trim();
    String caloriesCountUnit = _caloriesController.text.trim();
    String number = _servingCountController.text.replaceAll('x', '');
    if(foodName.isEmpty){
      Utils.showToastMessage(msg: "Please add the name of the food");
      return;
    }else if(caloriesCountUnit.isEmpty){
      Utils.showToastMessage(msg: "Please add the calories of the food");
      return;
    }

    final foodProvider = Provider.of<FoodsProvider>(context, listen: false);
    try{
      count = double.parse(number);
    }catch(e){
      debugPrint("Exception while parsing number: ${e.toString()}");
    }

    FoodsModel food = FoodsModel(
        foodID: widget.food.foodID,
        foodName: foodName,
        caloriesCount: int.parse(caloriesCountUnit),
        countUnit: count,
        createdAt: widget.food.createdAt,
    );
    foodProvider.editTheFoodConsumption(food);
    Navigator.pop(context, true);
  }

  Widget _buildFoodDetailsWidget(Color bgColor, Color textIconColor, Color dividerColor) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10)
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 15, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Food",
                    style: TextStyle(
                        fontSize: 18,
                        fontFamily: fontFamilyHelvetica,
                        color: textIconColor),
                  ),
                ),
                Expanded(child: TextField(
                  controller: _foodNameController,
                  textAlign: TextAlign.end,
                  onTapOutside: (_)=> FocusManager.instance.primaryFocus!.unfocus(),
                  style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),
                  decoration: const InputDecoration(
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: '•••',
                  ),
                ))
              ],
            ),),
          Container(
            height: 1,
            width: double.infinity,
            color: dividerColor,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 15, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Servings",
                    style: TextStyle(
                        fontSize: 18,
                        fontFamily: fontFamilyHelvetica,
                        color: textIconColor),
                  ),
                ),
                Expanded(child: TextField(
                  controller: _servingCountController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.end,
                  onTapOutside: (_)=> FocusManager.instance.primaryFocus!.unfocus(),
                  style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),
                  decoration: const InputDecoration(
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                  onChanged: (val){
                    if (!val.endsWith('x')) {
                      _servingCountController.value = TextEditingValue(
                        text: '${val}x',
                        selection: TextSelection.collapsed(offset: val.length), // Keep cursor before 'x'
                      );
                    }
                  },
                ))
              ],
            ),),
          Container(
            height: 1,
            width: double.infinity,
            color: dividerColor,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 15, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Calories",
                    style: TextStyle(
                        fontSize: 18,
                        fontFamily: fontFamilyHelvetica,
                        color: textIconColor),
                  ),
                ),
                Expanded(child: TextField(
                  controller: _caloriesController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.end,
                  onTapOutside: (_)=> FocusManager.instance.primaryFocus!.unfocus(),
                  style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),
                  decoration: const InputDecoration(
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: '0 Cal',
                  ),
                ))
              ],
            ),),
        ],
      ),
    );
  }

}