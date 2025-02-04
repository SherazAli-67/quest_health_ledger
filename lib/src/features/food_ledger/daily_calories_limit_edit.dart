import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import '../../res/app_colors.dart';

class DailyCaloriesLimitEdit extends StatefulWidget{
  final VoidCallback toggleCardTap;

  const DailyCaloriesLimitEdit({super.key, required this.toggleCardTap});

  @override
  State<DailyCaloriesLimitEdit> createState() => _DailyCaloriesLimitEditState();
}

class _DailyCaloriesLimitEditState extends State<DailyCaloriesLimitEdit> {
  late TextEditingController _limitController;

  @override
  void initState() {
    _limitController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _limitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.primaryBgColor,
      ),
      padding: const EdgeInsets.only(bottom: 20),
      child: Consumer<FoodsProvider>(builder: (ctx, foodProviderService, _){
        int? limit = foodProviderService.caloriesLimit;
        // debugPrint("Limit found: $limit");
        if(limit != null){
          _limitController.text = limit.toString();
        }
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Daily Calories", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.white),),
                  Row(
                    children: [
                      TextButton(onPressed: (){
                        widget.toggleCardTap();
                      }, child: const Text("CANCEL", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white,),)),
                      TextButton(onPressed: (){
                        String limit = _limitController.text.trim();
                        if(limit.trim().isNotEmpty){
                          int limitNumber = int.parse(limit);
                          if(limitNumber > 0){
                            foodProviderService.setCaloriesLimit(limit: limitNumber);
                            widget.toggleCardTap();
                          }
                        }
                      }, child: const Text("SAVE", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white,),))
                    ],
                  )
                ],
              ),
            ),
            Container(
                height: 1,
                width: double.infinity,
                color: AppColors.dividerColor
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Expanded(child:  Text("Enter Limit", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.white),)),
                  Expanded(
                    child: TextField(
                      controller: _limitController,
                      cursorColor: Colors.grey,
                      textAlign: TextAlign.end,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600,color: Colors.white),
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.zero,
                        border: InputBorder.none, // Removes default border
                        // labelStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.white),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: AppColors.dividerColor, width: 1.5), // Bottom border when not focused
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: AppColors.dividerColor, width: 2.0), // Bottom border when focused
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      onTapOutside: (_){
                        FocusManager.instance.primaryFocus!.unfocus();
                      },
                      onSubmitted: (val){
                        debugPrint("Submitted value: $val");
                      },
                      onEditingComplete: (){
                        String val = _limitController.text.trim();
                        debugPrint("Editing completed $val");
                      },

                    ),
                  )
                ],
              ),
            ),
          ],
        );
      })


    );
  }
}