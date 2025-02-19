import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:quest_health_ledger/src/models/weight_model.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';
import 'package:quest_health_ledger/src/widgets/title_row_widget.dart';
import '../../res/app_colors.dart';
import '../../res/app_strings.dart';

class EditWeightPage extends StatefulWidget{
  const EditWeightPage({super.key, required this.weight, required this.isDarkTheme});
  final WeightModel weight;
  final bool isDarkTheme;
  @override
  State<EditWeightPage> createState() => _EditWeightPageState();
}

class _EditWeightPageState extends State<EditWeightPage> {
  late TextEditingController _weightController;
  late DateTime _selectedDateTime;
  @override
  void initState() {
    _weightController = TextEditingController(text: widget.weight.weight.toString());
    _selectedDateTime = widget.weight.dateTime;
    super.initState();
  }

  @override
  void dispose() {
    _weightController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    Color bgColor = widget.isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    Color textIconColor = widget.isDarkTheme ? Colors.white : Colors.black;
    return Scaffold(
      backgroundColor: widget.isDarkTheme ? Colors.black : Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              const TitleRowWidget(pageTitle: "EDIT FOOD", title: "QUEST*",),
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
                                color: textIconColor),)),
                          Expanded(
                            child: TextField(
                              controller: _weightController,
                              cursorColor: Colors.grey,
                              autofocus: true,
                              textAlign: TextAlign.end,
                              style:  TextStyle(fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: textIconColor),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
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
                          left: 15, right: 15, bottom: 10),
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
                                  padding: EdgeInsets.zero
                              ),
                              onPressed: _onDatePickerTap, child: Text(
                            getFormattedTime, style: TextStyle(
                              fontSize: 18,
                              fontFamily: fontFamilyHelvetica,
                              color: textIconColor),))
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
                      }, child:  Text('CANCEL',  style: TextStyle(fontSize: 12, fontFamily: fontFamilyHelvetica, color: widget.isDarkTheme ? Colors.black : Colors.white),))),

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
                        if(_weightController.text.trim().isNotEmpty){
                          int weight = int.parse(_weightController.text.trim());

                          context.read<WeightProvider>().editWeightToConsumption(weightID: widget.weight.weightID, weight: weight, updatedDate: _selectedDateTime);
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

  String get getFormattedTime {
    return DateFormat("MMMM d, yyyy").format(_selectedDateTime);
  }

  void _onDatePickerTap() async {
    DateTime? dateTime  = await showDatePicker(context: context,  firstDate: DateTime(1975),
        lastDate: DateTime.now(),
        currentDate: _selectedDateTime,builder: (context, child) {
          return Theme(
            data: ThemeData.dark().copyWith(
              colorScheme: const ColorScheme.dark(
                primary: Colors.white, // buttons color
                onPrimary: Colors.black, //selected date color
                surface: AppColors.primaryBgColor,
                onSurface: Colors.white,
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
