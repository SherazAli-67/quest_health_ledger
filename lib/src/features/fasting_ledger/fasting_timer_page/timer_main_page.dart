import 'dart:async';
import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/helpers/date_time_helper.dart';
import 'package:quest_health_ledger/src/helpers/page_open_helper.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';
import 'package:quest_health_ledger/src/widgets/custom_circular_progress_indicator.dart';
import 'dart:math';

import '../../../providers/theme_service_provider.dart';
import '../../../widgets/delete_entry_page.dart';
import '../../weight_ledger/congrats_page.dart';
import 'elapsed_time_widget.dart';
import 'fasting_time_widget.dart';
import 'start_end_time_page.dart';

class TimerMainPage extends StatefulWidget {
  const TimerMainPage({super.key});

  @override
  State<TimerMainPage> createState() => _TimerMainPageState();
}

class _TimerMainPageState extends State<TimerMainPage> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  Timer? timer;
  late FastingProvider fastingProvider;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
   final provider = Provider.of<FastingProvider>(context, listen: false);

   WidgetsBinding.instance.addPostFrameCallback((_){
     Future.delayed(const Duration(milliseconds: 100)).then((val){
       _controller.value = provider.isRemainingTimeSelected ? 0 :1;
     });
   });
  }

  @override
  void dispose() {
    timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeServiceProvider>(context);
    fastingProvider = Provider.of<FastingProvider>(context,);
    final isDarkTheme = themeProvider.isDarkTheme;
    final progressColor = themeProvider.personalityColorHex;
    final primaryBgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    final textIconColor = isDarkTheme ? Colors.white : Colors.black;

    FastModel? currentFast;
    List<FastModel> fastingList = fastingProvider.fastingLedgerList.where((fast) => fast.status == 'running',).toList();
    if (fastingList.isNotEmpty) {
      currentFast = fastingList.first;
      startTimer(currentFast);
    }

    //Starting Time: 2025-03-06T16:18:31.718520, Ending Time: 2025-03-07T04:18:31.718520
    // debugPrint("Starting Time: ${fastingProvider.startingTime?.toIso8601String()}, Ending Time: ${fastingProvider.endingTime?.toIso8601String()}");
    return Column(
      children: [
        Expanded(
          child: Card(
            elevation: 0,
            color: primaryBgColor,
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10),),
            child: Stack(
              alignment: Alignment.center,
              children: [
                _buildFastProgressIndicator(progressColor: progressColor, currentFast: currentFast),

                Center(
                  child: AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      final angle = _animation.value * pi;

                      return Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.001)
                          ..rotateY(angle),
                        child: angle <= pi / 2
                            ? FastingTimeWidget(
                          toggleCard: _toggleCard,
                          isDarkTheme: isDarkTheme,
                          currentFast: currentFast,
                        )
                            : Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()..rotateY(pi),
                          child: ElapsedTimeWidget(
                            toggleCard: _toggleCard,
                            currentFast: currentFast,
                          ),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ),
        _buildStartEndTimeCard(currentFast, textIconColor, primaryBgColor),
        _buildActionButton(currentFast, primaryBgColor, textIconColor),
      ],
    );
  }

 /* void _toggleCard() {
    if (showElapsedTime) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    fastingProvider.toggleRemainingWidget();
    setState(() => showElapsedTime = !showElapsedTime);
  }*/

  void _toggleCard() {
    final pageProvider = Provider.of<FastingProvider>(context, listen: false);

    if (pageProvider.isRemainingTimeSelected) {
      _controller.forward();
    } else {
      _controller.reverse();
    }

    fastingProvider.toggleRemainingWidget();
  }

  void startTimer(FastModel currentFast) {
    timer?.cancel(); // Cancel previous timer
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      DateTime now = DateTime.now();

      // If fasting period is defined, check completion
      if (fastingProvider.startingTime != null && fastingProvider.endingTime != null) {
        if (now.isAfter(fastingProvider.endingTime!)) {
          fastTimeCompleted(currentFast);
          timer.cancel(); // Stop the timer after fasting ends
        }
      }
      // If no ending time is provided, check remaining duration
      else if (currentFast.remainingTime <= Duration.zero) {
        fastTimeCompleted(currentFast);
        timer.cancel(); // Stop the timer after fasting is completed
      }

      if (mounted) setState(() {}); // Update UI only if the widget is mounted
    });
  }
 /* void startTimer(FastModel currentFast) {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if(fastingProvider.startingTime != null && fastingProvider.endingTime != null){
        DateTime now = DateTime.now();
        if(now.isAfter(fastingProvider.endingTime!)){
          endFast(currentFast);
        }
      }else{
        if (currentFast.remainingTime.inMinutes <= 0) {
          fastTimeCompleted(currentFast);
        }
      }
      setState(() {});
    });
  }*/

  Future<void> fastTimeCompleted(FastModel currentFast) async {
    final endedFast = FastModel(
      fastID: currentFast.fastID,
      startDateTime: currentFast.startDateTime,
      endDateTime: DateTime.now(),
      status: "Completed",
    );

    final fastingProvider = Provider.of<FastingProvider>(context, listen: false);
    fastingProvider.endFast(endedFast);
    fastingProvider.resetStartAndEndTime();

    setState(()=> timer?.cancel());
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        reverseTransitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (context, animation, secondaryAnimation) => FadeTransition(
          opacity: animation,
          child: const CongratsPage(),
        ),
      ),
    );
  }

  Widget _buildStartEndTimeCard(FastModel? currentFast, Color textIconColor, Color primaryBgColor) {
    return Card(
        elevation: 0,
        color: primaryBgColor,
        margin: const EdgeInsets.only(bottom: 10),
        shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),),
      child:  IntrinsicHeight(
        child: Consumer<FastingProvider>(
          builder: (context, fastingProvider, _) {
            if (currentFast != null) {
              return _buildCurrentFastStartAndEndTimeWidget(currentFast, textIconColor);
            } else {
              return _buildDefaultStartEndTimeWidget(textIconColor);
            }
          },
        ),
      ),
    );
  }

  Widget _buildDefaultStartEndTimeWidget(Color textIconColor) {
    return Row(
      children: [
        _buildEmptyTimeSection("Start Time", true, textIconColor),
        const VerticalDivider(),
        _buildEmptyTimeSection("End Time", false, textIconColor),
      ],
    );
  }

  Widget _buildEmptyTimeSection(String title, bool isStart, Color textIconColor) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => onStartAndEndTimeTap(comingForStart: isStart),
              child: Text(
                title,
                style: TextStyle(fontSize: 20, color: textIconColor),
              ),
            ),
            const SizedBox(height: 2),
            const Text('- - : - -', style: AppTextStyles.headingTextStyle),
            const SizedBox(height: 2),
            Text("Date", style: TextStyle(fontSize: 20, color: textIconColor)),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentFastStartAndEndTimeWidget(FastModel? currentFast, Color textIconColor) {
    if (currentFast == null) return const SizedBox();
    DateTime startDateTime = fastingProvider.startingTime ?? currentFast.startDateTime;
    DateTime endDateTime = fastingProvider.endingTime ?? currentFast.endDateTime;

    //Start Time: 2025-03-06T16:18:31.718520, EndTime: 2025-03-07T04:18:31.718520
    // debugPrint("Start Time: ${fastingProvider.startingTime?.toIso8601String()}, EndTime: ${fastingProvider.endingTime?.toIso8601String()}");
    return Row(
      children: [
        _buildTimeSection("Start Time", true, textIconColor, startDateTime),
        const VerticalDivider(),
        _buildTimeSection("End Time", false, textIconColor, endDateTime),
      ],
    );
  }

  Widget _buildTimeSection(String title, bool isStart, Color textIconColor, DateTime dateTime) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => onStartAndEndTimeTap(comingForStart: isStart),
              child: Text(
                title,
                style: TextStyle(fontSize: 20, color: textIconColor),
              ),
            ),
            const SizedBox(height: 2),
            Text(DateTimeHelper.getStartTimeFromDate(dateTime), style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w600)),
            const SizedBox(height: 2),
            Text(DateTimeHelper.getFastDate(dateTime), style: TextStyle(fontSize: 20, color: textIconColor)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(FastModel? currentFast, Color primaryBgColor, Color textIconColor) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: primaryBgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
        onPressed: currentFast != null
            ? () => endFast(currentFast, isCancelled: true)
            : startNewFast,
        child: Text(
          currentFast != null ? 'END FAST' : 'START FAST',
          style: TextStyle(
            fontSize: 21,
            fontFamily: fontFamilyHelvetica,
            color: textIconColor,
          ),
        ),
      ),
    );
  }

  Future<void> startNewFast() async {
    final fastingProvider = Provider.of<FastingProvider>(context, listen: false);
    final now = DateTime.now();
    final endTimeHours = int.parse(fastingProvider.selectedPlan.split(':')[0]);
    final endTime = now.add(Duration(hours: endTimeHours));

    final newFast = FastModel(
      fastID: now.millisecondsSinceEpoch.toString(),
      startDateTime: now,
      endDateTime: endTime,
      status: "running",
    );

    fastingProvider.addFastToLedger(newFast);
    fastingProvider.setStartTime(now);
    fastingProvider.setEndTime(endTime);
    startTimer(newFast);
  }

  Future<void> endFast(FastModel currentFast, {bool isCancelled = false}) async {
    PageOpenHelper.openPageFromBottom(
      context: context,
      child: DeleteEntryPage(
        title: "QUEST*",
        subTitle: "FASTING LEDGER",
        onConfirmTap: () {
          final endedFast = FastModel(
            fastID: currentFast.fastID,
            startDateTime: currentFast.startDateTime,
            endDateTime: DateTime.now(),
            status: isCancelled ? "Cancelled" : "Completed",
          );

          final fastingProvider = Provider.of<FastingProvider>(context, listen: false);
          fastingProvider.endFast(endedFast);
          fastingProvider.resetStartAndEndTime();
          setState(() {
            timer?.cancel();
          });
        },
        isEndFast: true,
      ),
    );
  }

  double elapsedTimePercentage(FastModel currentFast) {
    final now = DateTime.now();
    DateTime startDateTime = fastingProvider.startingTime ?? currentFast.startDateTime;
    DateTime endDateTime = fastingProvider.endingTime ?? currentFast.endDateTime;

    final totalDuration = endDateTime.difference(startDateTime);
    final elapsedTime = now.difference(startDateTime);
    double percentageElapsed = elapsedTime.inMilliseconds / totalDuration.inMilliseconds;
    return percentageElapsed.clamp(0.0, 1.0);
  }

  Widget _buildFastProgressIndicator({required Color progressColor, FastModel? currentFast}) {
    final double percentage = currentFast != null ? elapsedTimePercentage(currentFast) : 0.0;

    return percentage >= 0.025
        ? CustomCircularProgressIndicator(
      radius: 160,
      lineWidth: 40,
      percent: percentage,
      backgroundColor: Colors.white,
      progressColor: progressColor,
    )
        : CircularPercentIndicator(
      radius: 160.0,
      lineWidth: 40,
      percent: percentage,
      progressColor: progressColor,
      backgroundColor: Colors.white,
    );
  }

  void onStartAndEndTimeTap({required bool comingForStart}) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        reverseTransitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (context, animation, secondaryAnimation) => StartEndTimePage(comingForStartTime: comingForStart),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, -1),
              end: const Offset(0, 0),
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            )),
            child: child,
          );
        },
      ),
    );
  }
}