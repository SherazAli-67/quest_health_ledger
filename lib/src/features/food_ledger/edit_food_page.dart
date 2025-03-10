import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/models/foods_model.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/widgets/title_row_widget.dart';
import '../../providers/theme_service_provider.dart';
import '../../res/app_colors.dart';
import '../../res/app_strings.dart';

class EditFoodPage extends StatefulWidget{
  const EditFoodPage({super.key, required this.food});
  final FoodsModel food;
  @override
  State<EditFoodPage> createState() => _EditFoodPageState();
}

class _EditFoodPageState extends State<EditFoodPage> {
  late TextEditingController servingCountController;

  @override
  void initState() {
    servingCountController = TextEditingController(text: '${widget.food.countUnit}x');
    super.initState();
  }

  @override
  void dispose() {
    servingCountController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color primaryBgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    Color textIconColor = isDarkTheme ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: isDarkTheme ? Colors.black : Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              const TitleRowWidget(pageTitle: "EDIT FOOD", title: "QUEST*",),
              const SizedBox(height: 10,),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: primaryBgColor,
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
                                color: textIconColor),
                          ),
                          Text(
                            widget.food.foodName,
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
                      color: isDarkTheme ? AppColors.dividerColor : AppColors.dividerColorWhite,
                    ),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10), child: Row(
                      children: [
                         Expanded(child:  Text("Servings", style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color:textIconColor),),),
                        Expanded(child: TextField(
                          controller: servingCountController,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.end,
                          onTapOutside: (_)=> FocusManager.instance.primaryFocus!.unfocus(),
                          style:  TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),
                          decoration: const InputDecoration(
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                          ),
                          onChanged: (val){
                            if (!val.endsWith('x')) {
                              servingCountController.value = TextEditingValue(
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
                      color: isDarkTheme ? AppColors.dividerColor : AppColors.dividerColorWhite,
                    ),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20), child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                         Text("Calories", style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),),
                        Text('${widget.food.caloriesCount}',  style:  TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica,  color: textIconColor),),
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
                        String number = servingCountController.text.replaceAll('x', '');
                        debugPrint("Number: $number");
                        if(int.parse(number) == widget.food.countUnit){
                          return;
                        }

                        if(number.isNotEmpty){
                          int count = int.parse(number);
                          // debugPrint("Count: $count and Calories count: ${widget.food.caloriesCount}");
                              FoodsModel food = FoodsModel(
                                  foodID: widget.food.foodID,
                                  foodName: widget.food.foodName,
                                  caloriesCount: widget.food.caloriesCount,
                                  createdAt: widget.food.createdAt,
                                countUnit: count
                              );
                              context.read<FoodsProvider>().editTheFoodConsumption(food);
                        }
                        Navigator.pop(context, true);
                      }, child: const Text('SAVE',  style: TextStyle(fontSize: 12, fontFamily: fontFamilyHelvetica, color: Colors.black),))),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}