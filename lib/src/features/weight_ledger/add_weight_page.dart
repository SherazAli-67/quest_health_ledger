import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/models/weight_model.dart';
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
  DateTime _selectedDateTime = DateTime.now();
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
    return Scaffold(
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
                  color: AppColors.primaryBgColor,
                ),
                child: Consumer<WeightProvider>(
                    builder: (ctx, weightProviderService, _) {
                      int? limit = weightProviderService.weightGoal;
                      _weightController.text = limit.toString();
                      return Column(
                        children: [

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15,),
                            child: Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              // crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const Expanded(child: Text("Weight",
                                  style: TextStyle(fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white),)),
                                Expanded(
                                  child: TextField(
                                    controller: _weightController,
                                    cursorColor: Colors.grey,
                                    autofocus: true,
                                    textAlign: TextAlign.end,
                                    style: const TextStyle(fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white),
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
                                const Expanded(child: Text("Date", style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),)),
                                TextButton(
                                    style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero
                                    ),
                                    onPressed: _onDatePickerTap, child: Text(
                                  getFormattedTime, style: const TextStyle(
                                    fontSize: 18,
                                    fontFamily: fontFamilyHelvetica,
                                    color: Colors.white),))
                              ],
                            ),
                          ),

                        ],
                      );
                    }),
              ),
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
                        if(_weightController.text.trim().isNotEmpty){
                          int weight = int.parse(_weightController.text.trim());
                          context.read<WeightProvider>().addWeightToConsumption(weight);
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
