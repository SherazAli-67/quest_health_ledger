import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/models/foods_model.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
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
  FoodsModel? selectedFood;
  late TextEditingController _servicesCountController;

  @override
  void initState() {
    _servicesCountController = TextEditingController(text: '1x');
    super.initState();
  }

  @override
  void dispose() {
    _servicesCountController.dispose();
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
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              const TitleRowWidget(pageTitle: "ADD FOOD"),
              const SizedBox(height: 10,),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Column(
                  children: [
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10), child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                           Text(
                            "Food",
                            style: TextStyle(
                                fontSize: 18,
                                fontFamily: fontFamilyHelvetica,
                                color:textIconColor),
                          ),
                          selectedFood == null
                            ? Row(
                          children: List.generate(3, (index){
                            return  Padding(
                              padding: const EdgeInsets.only(right: 5.0),
                              child: CircleAvatar(
                                radius: 2,
                                backgroundColor: textIconColor,
                              ),
                            );
                          }),
                        )
                              : Text(
                                  selectedFood!.foodName,
                                  style:  TextStyle(
                                      fontSize: 18,
                                      fontFamily: fontFamilyHelvetica,
                                      color: textIconColor),
                                ),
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
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20), child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                           Text(
                            "Calories",
                            style: TextStyle(
                                fontSize: 18,
                                fontFamily: fontFamilyHelvetica,
                                color: textIconColor),
                          ),
                          Text(
                            selectedFood != null
                                ? selectedFood!.caloriesCount.toString()
                                : '0 Cal',
                            style:  TextStyle(
                                fontSize: 18,
                                fontFamily: fontFamilyHelvetica,
                                color: textIconColor),
                          ),
                        ],
                    ),),
                  ],
                ),
              ),
              const SizedBox(height: 10,),
              Row(
                children: [
                  Expanded(child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)
                        )
                      ),
                      onPressed: (){
                        Navigator.of(context).pop();
                      }, child: const Text('CANCEL',  style: TextStyle(fontSize: 12, fontFamily: fontFamilyHelvetica, color: Colors.black),))),

                  const SizedBox(
                    width: 20,
                  ),
                  Expanded(child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)
                          )
                      ),
                      onPressed: (){
                        if(selectedFood != null){
                          String number = _servicesCountController.text.replaceAll('x', '');
                          if(number.isNotEmpty){
                            int count = int.parse(number);
                                FoodsModel food = FoodsModel(
                                    foodID: selectedFood!.foodID,
                                    foodName: selectedFood!.foodName,
                                    caloriesCount:
                                        (count * selectedFood!.caloriesCount),
                                    createdAt: DateTime.now());
                                context.read<FoodsProvider>().addFoodToConsumption(food);
                          }else{
                            FoodsModel food = FoodsModel(foodID: selectedFood!.foodID, foodName: selectedFood!.foodName, caloriesCount:selectedFood!.caloriesCount, createdAt: DateTime.now());

                            context.read<FoodsProvider>().addFoodToConsumption(food);
                          }

                          Navigator.pop(context, true);
                        }
                      }, child: const Text('SAVE',  style: TextStyle(fontSize: 12, fontFamily: fontFamilyHelvetica, color: Colors.black),))),

                ],
              ),
              const SizedBox(height: 10,),
              Expanded(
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
                                  itemCount: foodsService.myFoods.length,
                                  itemBuilder: (ctx, index){
                                    FoodsModel food = foodsService.myFoods[index];
                                    return GestureDetector(
                                      onTap: ()=> setState(()=> selectedFood = food),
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
                                                       /*   foodsService.addFoodToConsumption(food);
                                                          Navigator.pop(context, true);*/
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
                                                Text(food.caloriesCount.toString(),  style:  TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),),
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
                            );
                          })
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}