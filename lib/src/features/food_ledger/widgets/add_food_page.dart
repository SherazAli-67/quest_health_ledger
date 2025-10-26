import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/helpers/formating_helper.dart';
import 'package:quest_health_ledger/src/models/foods_model.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/utils/utils.dart';
import 'package:quest_health_ledger/src/widgets/cancel_save_btn.dart';
import 'package:quest_health_ledger/src/widgets/title_row_widget.dart';

import '../../../helpers/page_open_helper.dart';
import '../../../providers/theme_service_provider.dart';
import '../../../widgets/delete_entry_page.dart';

class AddFoodPage extends StatefulWidget{
  const AddFoodPage({super.key});

  @override
  State<AddFoodPage> createState() => _AddFoodPageState();
}

class _AddFoodPageState extends State<AddFoodPage> {
  late TextEditingController _servicesCountController;
  late TextEditingController _foodNameController;
  late TextEditingController _caloriesController;
  int? foodID;
  @override
  void initState() {
    _servicesCountController = TextEditingController(text: '1x');
    _foodNameController = TextEditingController();
    _caloriesController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _servicesCountController.dispose();
    _foodNameController.dispose();
    _caloriesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    Color dividerColor = isDarkTheme ? AppColors.dividerColor : AppColors.dividerColorWhite;
    Color textIconColor = isDarkTheme ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: isDarkTheme ? Colors.black : Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
          child: Column(
            children: [
              const TitleRowWidget(pageTitle: "ADD FOOD", title: 'QUEST*',),
              const SizedBox(height: 10,),
              _buildFoodDetailsWidget(bgColor, textIconColor, dividerColor),
              const SizedBox(height: 10,),
              CancelSaveButton(isDarkTheme: isDarkTheme, onSaveTap: _onSaveTap),
              const SizedBox(height: 10,),
              _buildFoodFromDatabaseWidget(bgColor, textIconColor, dividerColor),
            ],
          ),
        ),
      ),
    );
  }

  void _onSaveTap(){
    double count = 1;
    String foodName = _foodNameController.text.trim();
    String caloriesCountUnit = _caloriesController.text.trim();
    String number = _servicesCountController.text.replaceAll('x', '');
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
    // debugPrint("Food: $foodID, Name: $foodName, Servings: $count, Calories: $caloriesCountUnit");
    DateTime now = DateTime.now();
    FoodsModel food = FoodsModel(
        foodID: foodID ?? now.microsecondsSinceEpoch,
        foodName: foodName,
        caloriesCount: int.parse(caloriesCountUnit),
        countUnit: count,
        createdAt: now);

    // debugPrint("Map: ${food.toJson()}");
    foodProvider.addFoodToConsumption(food);
    Navigator.of(context).pop();
   /* if(foodProvider.totalFoodConsumed <= foodProvider.caloriesLimit){
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 500),
          reverseTransitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (context, animation, secondaryAnimation) => FadeTransition(
            opacity: animation,
            child: const CongratsPage(),
          ),
        ),
      );
    }else{
      Navigator.of(context).pop();
    }*/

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
                  controller: _servicesCountController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  textAlign: TextAlign.end,
                  onTapOutside: (_)=> FocusManager.instance.primaryFocus!.unfocus(),
                  style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),
                  decoration: const InputDecoration(
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                  onChanged: (val){
                    if (!val.endsWith('x')) {
                      _servicesCountController.value = TextEditingValue(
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

  Widget _buildFoodFromDatabaseWidget(Color bgColor, Color textIconColor, Color dividerColor) {
    return Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(10)
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        "Select Food From Your Database",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: textIconColor),
                      ),
                    ),
                    Container(
                     color: dividerColor,
                      height: 1,
                      width: double.infinity,
                    ),
                    Consumer<FoodsProvider>(
                        builder: (context, foodsService, _) {
                          return Expanded(
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: const BouncingScrollPhysics(),
                              itemCount: foodsService.myFoods.length,
                              itemBuilder: (context, index) {
                                final food = foodsService.myFoods[index];

                                return GestureDetector(
                                  onTap: (){
                                    foodID = food.foodID;
                                    _foodNameController.text = food.foodName;
                                    _caloriesController.text = food.caloriesCount.toString();
                                    setState(() {});
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(0), // Prevents overflow
                                    child: Slidable(
                                      endActionPane: ActionPane(
                                        extentRatio: 0.15, // Adjust width
                                        motion: const BehindMotion(),
                                        children: [
                                          SlidableAction(
                                            onPressed: (context) {
                                              PageOpenHelper.openPageFromBottom(
                                                context: context,
                                                child: DeleteEntryPage(
                                                  title: "QUEST*",
                                                  subTitle: "ADD FOOD",
                                                  onConfirmTap: ()=> foodsService.removeFoodFromDatabase(food),
                                                ),
                                              );
                                            },
                                            backgroundColor: AppColors.darkRedColor,
                                            foregroundColor: Colors.white,
                                            icon: Icons.cancel_outlined,
                                            padding: EdgeInsets.zero,
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(15),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  food.foodName,
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontFamily: fontFamilyHelvetica,
                                                    color: textIconColor,
                                                  ),
                                                ),
                                                Text(
                                                  FormatingHelper.formatDouble(food.countUnit * food.caloriesCount),
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontFamily: fontFamilyHelvetica,
                                                    color: textIconColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (index != foodsService.myFoods.length - 1)
                                            Container(
                                              color: dividerColor,
                                              height: 1,
                                              width: double.infinity,
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          );

                          /*return Expanded(
                            child: ListView.builder(
                                itemCount: foodsService.myFoods.length,
                                itemBuilder: (ctx, index){
                                  FoodsModel food = foodsService.myFoods[index];
                                  return GestureDetector(
                                    onTap: (){
                                      foodID = food.foodID;
                                      _foodNameController.text = food.foodName;
                                      _caloriesController.text = food.caloriesCount.toString();
                                      setState(() {});
                                    },
                                    child: Slidable(
                                      endActionPane:  ActionPane(
                                        extentRatio: 0.15, // Adjust width
                                        motion: const BehindMotion(),
                                        children: [
                                          SlidableAction(
                                            onPressed: (context) {
                                              PageOpenHelper.openPageFromBottom(
                                                  context: context,
                                                  child: DeleteEntryPage(
                                                      title: "QUEST*",
                                                      subTitle: "ADD FOOD",
                                                      onConfirmTap: () {
                                                     *//*   foodsService.addFoodToConsumption(food);
                                                        Navigator.pop(context, true);*//*
                                                      }));
                                            },
                                            backgroundColor: AppColors.darkRedColor, // Red background
                                            foregroundColor: Colors.white,
                                            icon: Icons.cancel_outlined, // Close (X) icon
                                            padding: EdgeInsets.zero, // Remove default padding
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          Padding(padding: const EdgeInsets.all(15), child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(food.foodName, style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),),
                                              Text('${food.countUnit * food.caloriesCount}',  style:  TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),),
                                            ],
                                          ),),
                                          if(index != foodsService.myFoods.length-1)
                                            Container(
                                              color: dividerColor,
                                              height: 1,
                                              width: double.infinity,
                                            ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                          );*/
                        })
                  ],
                ),
              ),
            );
  }

}