import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/widgets/title_row_widget.dart';


class AddWeightPage extends StatefulWidget{
  const AddWeightPage({super.key});

  @override
  State<AddWeightPage> createState() => _AddWeightPageState();
}

class _AddWeightPageState extends State<AddWeightPage> {
  late TextEditingController _weightController;
  DateTime? _selectedDateTime;
  late Color bgColor;
  late Color textIconColor;
  late bool isDarkTheme;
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
    isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    textIconColor = isDarkTheme ? Colors.white : Colors.black;
    return Scaffold(
      backgroundColor: isDarkTheme ? Colors.black : Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              const TitleRowWidget(pageTitle: "ADD WEIGHT", title: "QUEST*",),
              const SizedBox(height: 10,),
              Container(
                margin: const EdgeInsets.only(bottom: 20,),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: bgColor,
                ),
                child: Column(
                  children: [

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15,),
                      child: Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        // crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                           Expanded(child: Text("Weight",
                            style: TextStyle(fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color:textIconColor),)),
                          Expanded(
                            child: TextField(
                              controller: _weightController,
                              cursorColor: Colors.grey,
                              textAlign: TextAlign.end,
                              style:  TextStyle(fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: textIconColor),
                              decoration:  InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                hintText: '•••',
                                hintStyle: TextStyle(fontSize: 20, color: textIconColor),
                                // Removes default border
                                // labelStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.white),
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                              ),
                              keyboardType: TextInputType.number,
                              onTapOutside: (_) {
                                FocusManager.instance.primaryFocus!.unfocus();
                              },
                              onSubmitted: (val) {
                                debugPrint("Submitted value: $val");
                              },
                              onEditingComplete: () {
                                String val = _weightController.text.trim();
                                debugPrint("Editing completed $val");
                              },

                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(color: AppColors.dividerColor,),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 15,  bottom: 10),
                      child: Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        // crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                           Expanded(child: Text("Date", style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: textIconColor),)),
                          TextButton(
                              style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero),
                              onPressed: _onDatePickerTap,
                              child: _selectedDateTime == null
                                  ?  Text('•••',
                                      style:  TextStyle(
                                          fontSize: 20, color: textIconColor),
                                    )
                                  : Padding(
                                    padding: const EdgeInsets.only(right: 15.0),
                                    child: Text(
                                        getFormattedTime,
                                        style:  TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: textIconColor),
                                      ),
                                  ))
                        ],
                      ),
                    ),

                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: textIconColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)
                          )
                      ),
                      onPressed: (){
                        Navigator.of(context).pop();
                      }, child:  Text('CANCEL',  style: TextStyle(fontSize: 12, fontFamily: fontFamilyHelvetica, color: isDarkTheme ? Colors.black : Colors.white),))),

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
                        if(_weightController.text.trim().isNotEmpty && _selectedDateTime != null){
                          int weight = int.parse(_weightController.text.trim());

                          DateTime dateTime = DateTime(2025, 1, 29);
                          context.read<WeightProvider>().addWeightToConsumption(weight, dateTime);
                        }
                        Navigator.pop(context, true);
                      }, child:  Text('SAVE',  style: TextStyle(fontSize: 12, fontFamily: fontFamilyHelvetica, color: textIconColor),))),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String get getFormattedTime {
    return DateFormat("MMMM d, yyyy").format(_selectedDateTime!);
  }

  void _onDatePickerTap() async {
    DateTime? dateTime  = await showDatePicker(context: context,  firstDate: DateTime(1975),
        lastDate: DateTime.now(),
        currentDate: _selectedDateTime,builder: (context, child) {
          return Theme(
            data: ThemeData.dark().copyWith(
              colorScheme:  ColorScheme.dark(
                primary: textIconColor, // buttons color
                onPrimary: isDarkTheme ? Colors.black : Colors.white, //selected date color
                surface: bgColor,
                onSurface: textIconColor,
              ),
              // dialogBackgroundColor:Colors.blue[900],
            ),
            child: child!,
          );
        });
    if (dateTime != null) {
      debugPrint("Date Time: ${dateTime.day}");
      setState(() {
        _selectedDateTime = dateTime;
      });
    }
  }
}
