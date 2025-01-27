import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/end_fast.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/timer_page/elapsed_time_widget.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/timer_page/fasting_time_widget.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';
import 'dart:math';

class TimerMainPage extends StatefulWidget {
  const TimerMainPage({super.key});

  @override
  State<TimerMainPage> createState() => _TimerMainPageState();
}

class _TimerMainPageState extends State<TimerMainPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool showElapsedTime = false;
  late FastingProvider fastingProvider;

  FastModel? currentFast;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    WidgetsBinding.instance.addPostFrameCallback((callBack){
      fastingProvider = Provider.of<FastingProvider>(context,listen: false);
      Future.delayed(const Duration(seconds: 2)).then((_){
       loadFast();
      });
      debugPrint("Loading fast from timer page");

    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.primaryBgColor,
            ),
            padding: const EdgeInsets.all(20),
            child:  CircularPercentIndicator(
              radius: 150.0,
              lineWidth: 35.0,
              percent: currentFast != null ? elapsedTimePercentage() : 0.0,
              center: Center(
                child: AnimatedBuilder(
                  animation: _animation,
                  builder: (context, child) {
                    // Calculate rotation angle
                    final angle = _animation.value * pi;
                    final isFront = angle <= pi / 2; // Check which side is visible
      
                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001) // Perspective effect
                        ..rotateY(angle), // Apply Y-axis rotation
                      child: isFront
                          ? FastingTimeWidget(toggleCard: _toggleCard, currentFast: currentFast,)
                          : Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()..rotateY(pi),
                          child: ElapsedTimeWidget(toggleCard: _toggleCard, currentFast: currentFast,)
                      ),
                    );
                  },
                ),
              ),
              backgroundColor: Colors.white,
              progressColor: Colors.blue.withOpacity(0.5),
              circularStrokeCap: CircularStrokeCap.square,
            ),
          ),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.primaryBgColor,
            ),
            child:  IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Start Time",
                              style: AppTextStyles.headingTextStyle
                                  .copyWith(fontWeight: FontWeight.w500, color: Colors.white)),
                          const SizedBox(height: 2),
                          currentFast != null
                              ? Text(
                                  DateFormat.jm()
                                      .format(currentFast!.startDateTime),
                            style: const TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.w600),
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('- - ', style: AppTextStyles.headingTextStyle),
                              Text(': ', style: AppTextStyles.headingTextStyle),
                              Text('- -', style: AppTextStyles.headingTextStyle),
                            ],
                          ) ,
                          Text("Today", style: AppTextStyles.headingTextStyle.copyWith(fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ),
                  const VerticalDivider(),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("End Time",
                              style: AppTextStyles.headingTextStyle.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white)),
                          currentFast != null
                              ? Text(
                            DateFormat.jm().format(currentFast!.endDateTime),
                            style: const TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.w600),
                          )
                              : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('- - ', style: AppTextStyles.headingTextStyle),
                              Text(': ', style: AppTextStyles.headingTextStyle),
                              Text('- -', style: AppTextStyles.headingTextStyle),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text("Tomorrow", style: AppTextStyles.headingTextStyle.copyWith(fontWeight: FontWeight.w500, color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 75,
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBgColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: currentFast != null ? ()=> endFast(isCancelled: true) : startNewFast,
              child: Text(currentFast !=null ? 'END FAST' : 'Start Fasting', style: AppTextStyles.headingTextStyle),
            ),
          ),
        ],
      ),
    );
  }


  void _toggleCard() {
    if (showElapsedTime) {
      _controller.forward(); // Animate forward to flip
    } else {
      _controller.reverse(); // Animate backward to flip back
    }
    setState(() {
      showElapsedTime = !showElapsedTime;
    });
  }

  /// Load FastModel from SharedPreferences
  Future<void> loadFast() async {
    final fastingList = fastingProvider.fastingList.where((fast)=> fast.status == 'running').toList();
    debugPrint("Fasting list received: ${fastingList.length}");
    if (fastingList.isNotEmpty) {
      setState(()=> currentFast = fastingList.first);
      startTimer();
    }
  }

  /// Start a new fasting session
  Future<void> startNewFast() async {
    final now = DateTime.now();
    final endTime = now.add(const Duration(hours: 16)); // 16 hours fasting

    final newFast = FastModel(
      fastID: DateTime.now().millisecondsSinceEpoch.toString(),
      startDateTime: now,
      endDateTime: endTime,
      status: "running",
    );

    setState(()=>  currentFast = newFast);

    fastingProvider.addToFastingList(newFast);
    startTimer();
  }

  /// Update the remaining time periodically
  void startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (currentFast != null) {
        setState(() {
          if (currentFast!.remainingTime == Duration.zero) {
            timer?.cancel();
          }
        });
      }
    });

  }

  /// End the current fasting session
  Future<void> endFast({bool isCancelled = false}) async {
    if (currentFast != null) {
    bool? isEnd =  await showCupertinoModalBottomSheet(
        context: context,
        builder: (context) {
          return const EndFast();
        });
    if(isEnd != null && isEnd ){
      // Update the fast status to "Completed"
      final endedFast = FastModel(
        fastID: currentFast!.fastID,
        startDateTime: currentFast!.startDateTime,
        endDateTime: DateTime.now(),
        status: isCancelled ? "Cancelled" : "Completed",
      );

      fastingProvider.endFast(endedFast);
      setState(() {
        currentFast = null;
        timer?.cancel();
      });
    }
    }
  }

  double elapsedTimePercentage(){
    // Get the current time (e.g., simulating the current progress)
    DateTime now = DateTime.now(); // Simulated current time

    // Total duration in seconds
    Duration totalDuration = currentFast!.endDateTime.difference(currentFast!.startDateTime);

    // Elapsed time in seconds
    Duration elapsedTime = now.difference(currentFast!.startDateTime);

    // Calculate the percentage
    double percentageElapsed = elapsedTime.inMilliseconds / totalDuration.inMilliseconds;


    // Ensure percentage is between 0 and 1
    percentageElapsed = percentageElapsed.clamp(0.0, 1.0);
    return percentageElapsed;
  }
}
