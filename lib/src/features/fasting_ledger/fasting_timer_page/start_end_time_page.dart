import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import '../../../res/app_text_styles.dart';

class StartEndTimePage extends StatefulWidget{
  const StartEndTimePage({super.key, required this.comingForStartTime});
  final bool comingForStartTime;
  @override
  State<StartEndTimePage> createState() => _StartEndTimePageState();
}

class _StartEndTimePageState extends State<StartEndTimePage> {
  int selectedHour = 11;
  int selectedMinute = 37;
  String selectedPeriod = "AM";

  late FastingProvider fastingProvider;

  @override
  void initState() {
    super.initState();
    _initTime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("QUEST", style: AppTextStyles.headingTextStyle),
                  Text(widget.comingForStartTime ? "EDIT START TIME" :"EDIT END TIME", style: const TextStyle(fontSize: 24, color: Colors.white),)
                ],
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Hours Picker (1 to 24)
                    Expanded(
                      child: CupertinoPicker(
                        itemExtent: 60,
                        scrollController: FixedExtentScrollController(initialItem: selectedHour - 1),
                        onSelectedItemChanged: (index) {
                          setState(() {
                            selectedHour = index + 1;
                          });
                        },
                        children: List.generate(24, (index) {
                          return _pickerItem("${index + 1}", index + 1 == selectedHour);
                        }),
                      ),
                    ),

                    // Minutes Picker (0 to 59)
                    Expanded(
                      child: CupertinoPicker(
                        itemExtent: 60,
                        scrollController: FixedExtentScrollController(initialItem: selectedMinute),
                        onSelectedItemChanged: (index) {
                          setState(() {
                            selectedMinute = index;
                          });
                        },
                        children: List.generate(60, (index) {
                          return _pickerItem(index.toString().padLeft(2, '0'), index == selectedMinute);
                        }),
                      ),
                    ),

                    // AM/PM Picker
                    Expanded(
                      child: CupertinoPicker(
                        itemExtent: 60,
                        scrollController: FixedExtentScrollController(initialItem: selectedPeriod == "AM" ? 0 : 1),
                        onSelectedItemChanged: (index) {
                          setState(() {
                            selectedPeriod = index == 0 ? "AM" : "PM";
                          });
                        },
                        children: ["AM", "PM"].map((e) => _pickerItem(e, e == selectedPeriod)).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25)
                      ), child: const Text("CANCEL",style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500, color: Colors.black),),
                    ),
                  ),
                  const SizedBox(width: 20,),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onSaveTap,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBgColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25)
                      ), child: const Text("SAVE",style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600, color: Colors.white),),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Styling Picker Item with Background for Selected Value
  Widget _pickerItem(String text, bool isSelected) {
    return Container(
      width: double.infinity, // Ensures full width
      margin: const EdgeInsets.symmetric(horizontal: 10), // Reduce margin if needed
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primaryBgColor : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 35,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Colors.white : Colors.white54,
        ),
      ),
    );
  }

  void onSaveTap()async{

    if(widget.comingForStartTime){
      await fastingProvider.setStartTime(hour: selectedHour, minutes: selectedMinute, selectedPeriod: selectedPeriod);
    }else{
      await fastingProvider.setEndTime(hour: selectedHour, minutes: selectedMinute, selectedPeriod: selectedPeriod);

    }
    _onPopup();
  }

  void _onPopup() {
    Navigator.of(context).pop();
  }

  void _initTime() {
    fastingProvider = Provider.of<FastingProvider>(context, listen: false);
    String timeFromStorage = '';
    if(widget.comingForStartTime){
      timeFromStorage = fastingProvider.startingTime;
    }else{
      timeFromStorage = fastingProvider.endingTime;
    }

    List<String> times = timeFromStorage.split(':');
    if(times.length > 1){
      selectedHour = int.parse(times[0]);
      selectedMinute = int.parse(times[1]);
      selectedPeriod = times[2];
      setState(() {});
    }
  }
}