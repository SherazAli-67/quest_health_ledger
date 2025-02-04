import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:quest_health_ledger/src/features/food_ledger/edit_food_page.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/widgets/delete_entry_page.dart';
import '../../../helpers/page_open_helper.dart';
import '../../../models/foods_model.dart';
import '../../../res/app_colors.dart';

class FoodLedgerItemWidget extends StatefulWidget{
  final DateTime dateTime;
  final List<FoodsModel> foodsLedger;
  const FoodLedgerItemWidget({super.key, required this.dateTime, required this.foodsLedger});

  @override
  State<FoodLedgerItemWidget> createState() => _FoodLedgerItemWidgetState();
}

class _FoodLedgerItemWidgetState extends State<FoodLedgerItemWidget> {
  bool viewMore = false;

  int caloriesCount = 0;
  @override
  void initState() {
    for (var food in widget.foodsLedger) {
      caloriesCount+= food.caloriesCount;
    }
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(firstChild: _buildCollapsedWidget(),
      secondChild: _buildExpandedWidget(),
      crossFadeState: viewMore ? CrossFadeState.showSecond : CrossFadeState.showFirst,
      duration: const Duration(milliseconds: 400),);
  }

  _buildCollapsedWidget() {
    String formattedDate = DateFormat('MMM d, yyyy').format(widget.dateTime);
    bool isTodayDate = isToday(widget.dateTime);
    return GestureDetector(
      onTap: () => setState(() => viewMore = !viewMore),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: isTodayDate ? AppColors.progressBlueColor : AppColors.primaryBgColor, // Dark background color
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(isTodayDate ? 'Today, $formattedDate' : formattedDate, style: TextStyle(fontSize: 18, color:  isTodayDate ? Colors.black : Colors.white)),
            Text(caloriesCount.toString(), style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color:  isTodayDate ? Colors.black : Colors.white),)
          ],
        ),
      ),
    );
  }

  _buildExpandedWidget() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryBgColor, // Dark background color
        borderRadius: BorderRadius.circular(10),
      ),
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          _buildCollapsedWidget(),
          if(!isToday(widget.dateTime))
            Container(
              height: 1,
              color: AppColors.dividerColor,
              width: double.infinity,
            ),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(widget.foodsLedger.length, (index){
                FoodsModel food = widget.foodsLedger[index];
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(5),
                      child: Slidable(
                        endActionPane: ActionPane(
                          extentRatio: 0.3, // Adjust width
                          motion: const BehindMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (context) {
                                PageOpenHelper.openPageFromBottom(
                                    context: context,
                                    child:  EditFoodPage(food: food,));
                              },
                              backgroundColor: Colors.white, // Red background
                              foregroundColor: Colors.black,
                              icon: Icons.more_horiz_rounded, // Close (X) icon
                              padding: EdgeInsets.zero, // Remove default padding

                            ),
                            SlidableAction(
                              onPressed: (context) {
                                PageOpenHelper.openPageFromBottom(
                                    context: context,
                                    child: DeleteEntryPage(
                                        title: "QUEST*",
                                        subTitle: "FOOD LEDGER",
                                        onConfirmTap: () {
                                           context.read<FoodsProvider>().removeFoodToConsumption(food);
                                          Navigator.pop(context, true);
                                        }));
                              },
                              backgroundColor: AppColors.colorRed, // Red background
                              foregroundColor: Colors.white,
                              icon: Icons.cancel_outlined, // Close (X) icon
                              padding: EdgeInsets.zero, // Remove default padding

                            ),

                          ],
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 10),
                          // decoration: BoxDecoration(
                          //   color: AppColors.primaryBgColor, // Dark background color
                          //   borderRadius: BorderRadius.circular(10),
                          // ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(food.foodName,
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.white,fontFamily: fontFamilyHelvetica)),
                              Text(food.caloriesCount.toString(),
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if(index != widget.foodsLedger.length-1)
                      Container(
                        height: 1,
                        color: AppColors.dividerColor,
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
}