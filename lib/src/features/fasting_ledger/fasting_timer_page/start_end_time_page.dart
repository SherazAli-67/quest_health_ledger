import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import '../../../res/app_text_styles.dart';

class StartEndTimePage extends StatefulWidget{
  const StartEndTimePage({super.key, required this.comingForStartTime,});
  final bool comingForStartTime;
  @override
  State<StartEndTimePage> createState() => _StartEndTimePageState();
}

class _StartEndTimePageState extends State<StartEndTimePage> {
  late int selectedHour;
  late int selectedMinute;
  late String selectedPeriod;

  late FastingProvider fastingProvider;

  @override
  void initState() {
    super.initState();
    _initTime();
  }

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    fastingProvider =  Provider.of<FastingProvider>(context);
    Color textIconColor = isDarkTheme ? Colors.white : Colors.black;
    return Scaffold(
      backgroundColor: isDarkTheme ? Colors.black : Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("QUEST*", style: AppTextStyles.headingTextStyle),
                  Text(
                    widget.comingForStartTime
                        ? "EDIT START TIME"
                        : "EDIT END TIME",
                    style:  TextStyle(fontSize: 24, color: textIconColor),
                  )
                ],
              ),
              Expanded(
                  child: CustomTimePicker(
                      onHourChange: onHourChange,
                      onMinuteChange: onMinuteChange,
                      onPeriodChange: onPeriodChange,
                    isDarkTheme: isDarkTheme,
                  )),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(color: Color(0xffD4D4D4), width: 1)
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

  void _initTime() {
    DateTime now = DateTime.now();
    selectedHour = now.hour;
    selectedMinute = now.minute;
    selectedPeriod = now.hour >= 12 ? "PM" : "AM";

   /* fastingProvider = Provider.of<FastingProvider>(context, listen: false);
    FastModel? currentFast;
    List<FastModel> fastingList = fastingProvider.fastingLedgerList.where((fast) => fast.status == 'running',).toList();
    if (fastingList.isNotEmpty) {
      currentFast = fastingList.first;
    }
    late DateTime timeFromStorage;
    if(widget.comingForStartTime){
      timeFromStorage = fastingProvider.startingTime != null
          ? fastingProvider.startingTime!
          : currentFast != null
          ? currentFast.startDateTime
          : DateTime.now();
    }else{
      timeFromStorage = fastingProvider.endingTime != null
          ? fastingProvider.endingTime!
          : currentFast != null
          ? currentFast.endDateTime
          : DateTime.now();
    }

    selectedHour = timeFromStorage.hour;
    selectedMinute = timeFromStorage.minute;
    selectedPeriod = timeFromStorage.hour >= 12 ? "PM" : "AM";*/
    setState(() {});
  }

  void onHourChange(int hour){
    selectedHour = hour;
  }

  void onMinuteChange(int minutes){
    selectedMinute = minutes;
  }

  void onPeriodChange(String period){
    selectedPeriod = period;
  }

  void onSaveTap()async{
    int hour = selectedHour;
    if (selectedPeriod == "PM" && selectedHour != 12) {
      hour += 12;
    } else if (selectedPeriod == "AM" && selectedHour == 12) {
      hour = 0; // Midnight case
    }

    fastingProvider = Provider.of<FastingProvider>(context, listen: false);
// Create DateTime object with today's date


    if(widget.comingForStartTime){
      DateTime startingTime = fastingProvider.startingTime ?? DateTime.now();
      DateTime selectedDateTime = DateTime(
        startingTime.year,
        startingTime.month,
        startingTime.day,
        hour,
        selectedMinute,
      );
      await  fastingProvider.setStartTime(selectedDateTime);
    }else{
      DateTime endingTime = fastingProvider.endingTime ?? DateTime.now();
      DateTime selectedDateTime = DateTime(
        endingTime.year,
        endingTime.month,
        endingTime.day,
        hour,
        selectedMinute,
      );
      await fastingProvider.setEndTime(selectedDateTime);
    }
    _onPopup();
  }

  void _onPopup() {
    Navigator.of(context).pop();
  }
}

class CustomTimePicker extends StatefulWidget {
  const CustomTimePicker(
      {super.key,
      required this.onHourChange,
      required this.onMinuteChange,
      required this.onPeriodChange,
      required this.isDarkTheme,
      });
  final Function(int hour) onHourChange;
  final Function(int hour) onMinuteChange;
  final Function(String period) onPeriodChange;
  final bool isDarkTheme;
  @override
  State<CustomTimePicker> createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  final int loopMultiplier = 100; // Makes infinite scrolling effect
  late FixedExtentScrollController _hourController;
  late FixedExtentScrollController _minuteController;
  late FixedExtentScrollController _periodController;

  final List<String> hours = List.generate(12, (index) => (index + 1).toString().padLeft(2, '0'));
  final List<String> minutes = List.generate(60, (index) => index.toString().padLeft(2, '0'));
  final List<String> periods = ["AM", "PM"];

  late int selectedHour;
  late int selectedMinute;
  late String selectedPeriod;

  @override
  void initState() {
    super.initState();
    int middleHour = (loopMultiplier ~/ 2) * hours.length;
    int middleMinute = (loopMultiplier ~/ 2) * minutes.length;
    DateTime now = DateTime.now();
    selectedHour = now.hour;
    selectedMinute = now.minute;
    selectedPeriod = now.hour >= 12 ?  'PM' : 'AM';

    _hourController = FixedExtentScrollController(initialItem: middleHour + selectedHour - 1);
    _minuteController = FixedExtentScrollController(initialItem: middleMinute + selectedMinute);
    _periodController = FixedExtentScrollController(initialItem: periods.indexOf(selectedPeriod));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildInfinitePicker(_hourController, hours, "hour", (index) {
              setState(()=> selectedHour = int.parse(hours[index % hours.length]));
              widget.onHourChange(selectedHour);
            }),
            const SizedBox(width: 8),
            _buildInfinitePicker(_minuteController, minutes, "minute", (index) {
              setState(()=> selectedMinute = int.parse(minutes[index % minutes.length]));
              widget.onMinuteChange(selectedMinute);
            }),
            const SizedBox(width: 8),
            _buildFixedPicker(_periodController, periods, "period", (index) {
              setState(()=> selectedPeriod = periods[index]);
              widget.onPeriodChange(selectedPeriod);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildInfinitePicker(FixedExtentScrollController controller, List<String> values, String type, ValueChanged<int> onChanged) {

    return SizedBox(
      width: 90,
      child: CupertinoPicker.builder(
        itemExtent: 80,
        scrollController: controller,
        selectionOverlay: Container(
          margin: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: widget.isDarkTheme ? AppColors.primaryBgColor.withOpacity(0.5) : AppColors.primaryBgColorWhite.withOpacity(0.5)
          ),
        ),
        onSelectedItemChanged: (index) {
          int actualIndex = index % values.length;
          onChanged(actualIndex);

          // Reset scroll position when reaching limits
          if (index < values.length) {
            controller.jumpToItem(index + values.length * (loopMultiplier ~/ 2));
          } else if (index > values.length * (loopMultiplier - 1)) {
            controller.jumpToItem(index - values.length * (loopMultiplier ~/ 2));
          }
        },
        childCount: values.length * loopMultiplier,
        itemBuilder: (context, index) {
          final actualIndex = index % values.length;
          bool isSelected = index == controller.selectedItem;
          Color selectedItemColor =
          (widget.isDarkTheme && isSelected) ? Colors.white
              : (!widget.isDarkTheme && isSelected)
              ? Colors.black
              : widget.isDarkTheme ? Colors.white : Colors.black;
          return Center(
            child: Text(
              values[actualIndex],
              style: TextStyle(
                  fontSize: 35,
                  fontWeight:  index == controller.selectedItem ?  FontWeight.bold : FontWeight.normal,
                  color:   selectedItemColor
              ),

            ),
          );
        },
      ),
    );
  }

  Widget _buildFixedPicker(FixedExtentScrollController controller, List<String> values, String type, ValueChanged<int> onChanged) {
    return SizedBox(
      width: 90,
      child: CupertinoPicker(
        itemExtent: 80,
        scrollController: controller,
        selectionOverlay: Container(
          margin: const EdgeInsets.all(5),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: widget.isDarkTheme ? AppColors.primaryBgColor.withOpacity(0.5) : AppColors.primaryBgColorWhite.withOpacity(0.5)
          ),
        ),
        onSelectedItemChanged: (index) => onChanged(index),
        children: values.map((value) {
          bool isSelected = value == selectedPeriod;
          Color selectedItemColor =
          (widget.isDarkTheme && isSelected) ? Colors.white
              : (!widget.isDarkTheme && isSelected)
              ? Colors.black
              : widget.isDarkTheme ? Colors.white : Colors.black;
          return Center(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 30,
                fontWeight: isSelected
                    ? FontWeight.bold : FontWeight.normal,
                color: selectedItemColor
              ),
            ),
          );
        }).toList(),
      ),
    );
  }


}
