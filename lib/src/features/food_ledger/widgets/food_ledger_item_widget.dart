import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/features/food_ledger/edit_food_page.dart';
import 'package:quest_health_ledger/src/helpers/formating_helper.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/widgets/delete_entry_page.dart';
import '../../../helpers/page_open_helper.dart';
import '../../../models/foods_model.dart';
import '../../../providers/theme_service_provider.dart';
import '../../../res/app_colors.dart';

class FoodLedgerItemWidget extends StatefulWidget{
  final DateTime dateTime;
  final List<FoodsModel> foodsLedger;
  const FoodLedgerItemWidget({super.key, required this.dateTime, required this.foodsLedger});

  @override
  State<FoodLedgerItemWidget> createState() => _FoodLedgerItemWidgetState();
}

class _FoodLedgerItemWidgetState extends State<FoodLedgerItemWidget>{
  bool viewMore = false;
  late bool isDarkTheme;
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeServiceProvider>(context);
    isDarkTheme = themeProvider.isDarkTheme;
    Color personalityColor = themeProvider.personalityColorHex;
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;

    return AnimatedCrossFade(
      firstChild: _buildCollapsedWidget(bgColor: bgColor, personalityColor: personalityColor),
      secondChild: _buildExpandedWidget(bgColor: bgColor, personalityColor: personalityColor),
      crossFadeState: viewMore ? CrossFadeState.showSecond : CrossFadeState.showFirst,
      duration: const Duration(milliseconds: 600),
    );
  }

  Widget _buildCollapsedWidget({required Color bgColor, required Color personalityColor,}) {
    String formattedDate = DateFormat('MMM d, yyyy').format(widget.dateTime);
    bool isTodayDate = isToday(widget.dateTime);
    return GestureDetector(
      onTap: (){
        if(widget.foodsLedger.isEmpty){
          null;
        }else{
          setState(() => viewMore = !viewMore);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: isTodayDate ? personalityColor : bgColor, // Dark background color
          borderRadius: viewMore && widget.foodsLedger.isNotEmpty ? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)): BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            isTodayDate
                ? Text('Today, $formattedDate', style: const TextStyle(fontSize: 19, color: Colors.white),)
                : Text(formattedDate, style: TextStyle(fontSize: 19, color: isDarkTheme ? Colors.white : Colors.black),),

            widget.foodsLedger.isEmpty  ? const Icon(Icons.more_horiz_rounded, color: Colors.white, size: 30,) : Text(
              caloriesCount,
              style: TextStyle(
                  fontSize: 19,
                  color: isTodayDate ? Colors.white : isDarkTheme
                      ? Colors.white
                      : Colors.black),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedWidget({required Color bgColor, required Color personalityColor}) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        // Dark background color
        borderRadius: BorderRadius.circular(10),
      ),
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          _buildCollapsedWidget(bgColor: bgColor, personalityColor: personalityColor),
          if(!isToday(widget.dateTime))
            Container(
              height: 1,
              color: isDarkTheme ? AppColors.dividerColor : AppColors.dividerColorWhite,
              width: double.infinity,
            ),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(widget.foodsLedger.length, (index){
                FoodsModel food = widget.foodsLedger[index];
                return Column(
                  children: [
                    Slidable(
                      endActionPane: ActionPane(
                        extentRatio: 0.3, // Adjust width
                        motion: const ScrollMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (context) {
                              PageOpenHelper.openPageFromBottom(
                                  context: context,
                                  child:  EditFoodPage(food: food,));
                            },
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            icon: Icons.more_horiz_rounded,
                          ),
                          SlidableAction(
                            onPressed: (context) {
                              PageOpenHelper.openPageFromBottom(
                                  context: context,
                                  child: DeleteEntryPage(
                                      title: "QUEST*",
                                      subTitle: "FOOD LEDGER",
                                      onConfirmTap: ()=> _onDeleteFoodTap(food)));
                            },
                            backgroundColor: AppColors.colorRed, // Red background
                            foregroundColor: Colors.white,
                            icon: Icons.cancel_outlined, // Close (X) icon
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(food.foodName,
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: fontFamilyHelvetica)),
                            Text(FormatingHelper.formatDouble(food.countUnit * food.caloriesCount),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                )),
                          ],
                        ),
                      ),
                    ),
                    if(index != widget.foodsLedger.length-1)
                      Container(
                        height: 1,
                        color:  isDarkTheme ? AppColors.dividerColor : AppColors.dividerColorWhite,
                        width: double.infinity,
                      ),
                  ],
                );
              }).toList(),
            ),
          )
        ],
      ),
    );
  }

  bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }

  String get caloriesCount {
    double caloriesCount = 0;
    for (var food in widget.foodsLedger) {
      caloriesCount+= food.countUnit * food.caloriesCount;
    }
    return FormatingHelper.formatDouble(caloriesCount);
  }

  void _onDeleteFoodTap(FoodsModel food) {
    final foodsProvider = Provider.of<FoodsProvider>(context, listen: false);
    foodsProvider.removeFoodToConsumption(food);
  }



}