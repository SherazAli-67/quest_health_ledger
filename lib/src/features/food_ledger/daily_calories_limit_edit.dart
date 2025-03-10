import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import '../../providers/theme_service_provider.dart';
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
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    Size size = MediaQuery.of(context).size;
    return Container(
      width: double.infinity,
        height: size.height*0.15,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: bgColor
      ),
      padding: const EdgeInsets.only(bottom: 20),
      child: Consumer<FoodsProvider>(builder: (ctx, foodProviderService, _){
        int limit = foodProviderService.caloriesLimit;
        _limitController.text = limit.toString();
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                    const Text(
                      "Daily Calories",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,),
                    ),
                    Row(
                    children: [
                      TextButton(onPressed: ()=>  widget.toggleCardTap(),
                            child:  Text(
                              "CANCEL",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                  color: isDarkTheme ? Colors.white : Colors.black
                              ),
                            )),
                        TextButton(onPressed: (){
                        String limit = _limitController.text.trim();
                        if(limit.trim().isNotEmpty){
                          int limitNumber = int.parse(limit);
                          if(limitNumber > 0){
                            foodProviderService.setCaloriesLimit(limit: limitNumber);
                            widget.toggleCardTap();
                          }
                        }
                            },
                            child:  Text(
                              "SAVE",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: isDarkTheme ? Colors.white : Colors.black
                              ),
                            ))
                      ],
                  )
                ],
              ),
            ),
            Container(
                height: 1,
                width: double.infinity,
                color: isDarkTheme ? AppColors.dividerColor : AppColors.dividerColorWhite
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                    const Expanded(
                        child: Text(
                      "Enter Limit",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,),
                    )),
                    Expanded(
                    child: TextField(
                      controller: _limitController,
                      cursorColor: Colors.grey,
                      textAlign: TextAlign.end,
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,),
                        decoration:  InputDecoration(
                        contentPadding: EdgeInsets.zero,
                        border: InputBorder.none, // Removes default border
                        // labelStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.white),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: isDarkTheme ?  AppColors.dividerColor : AppColors.dividerColorWhite, width: 1.5), // Bottom border when not focused
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color:isDarkTheme ?  AppColors.dividerColor : AppColors.dividerColorWhite, width: 2.0), // Bottom border when focused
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