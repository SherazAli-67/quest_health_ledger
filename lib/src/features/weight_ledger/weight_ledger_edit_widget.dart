import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';
import '../../providers/theme_service_provider.dart';
import '../../res/app_colors.dart';

class WeightGoaEditWidget extends StatefulWidget{
  final VoidCallback toggleCardTap;

  const WeightGoaEditWidget({super.key, required this.toggleCardTap});

  @override
  State<WeightGoaEditWidget> createState() => _WeightGoaEditWidgetState();
}

class _WeightGoaEditWidgetState extends State<WeightGoaEditWidget> {
  late TextEditingController _weightController;

  @override
  void initState() {
    _weightController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    Color dividerColor = isDarkTheme ? AppColors.dividerColor : AppColors.dividerColorWhite;
    Size size = MediaQuery.of(context).size;

    return Container(
      height: size.height*0.16,
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 20,),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: bgColor,
        ),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Consumer<WeightProvider>(builder: (ctx, foodProviderService, _){
          int limit = foodProviderService.weightGoal;
          _weightController.text = limit.toString();
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Weight Goal",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,),
                    ),
                    Row(
                      children: [
                        TextButton(onPressed: (){
                          widget.toggleCardTap();
                            },
                            child: Text(
                              "CANCEL",
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: isDarkTheme
                                      ? Colors.white
                                      : Colors.black),
                            )),
                        TextButton(onPressed: (){
                          String limit = _weightController.text.trim();
                          if(limit.trim().isNotEmpty){
                            int weightGoal = int.parse(limit);
                            if(weightGoal > 0){
                              foodProviderService.setWeightGoal(weight: weightGoal);
                              widget.toggleCardTap();
                            }
                          }
                            },
                            child: Text(
                              "SAVE",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: isDarkTheme ? Colors.white : Colors.black,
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
                  color: dividerColor
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Expanded(
                        child: Text(
                      "Enter Weight",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          ),
                    )),
                    Expanded(
                      child: TextField(
                        controller: _weightController,
                        cursorColor: Colors.grey,
                        textAlign: TextAlign.end,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600,),
                        decoration:  InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none, // Removes default border
                          // labelStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.white),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: dividerColor, width: 1), // Bottom border when not focused
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: dividerColor, width: 2.0), // Bottom border when focused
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
                          String val = _weightController.text.trim();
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