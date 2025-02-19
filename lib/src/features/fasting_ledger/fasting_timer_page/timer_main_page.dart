import 'dart:async';
import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/end_fast.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';
import 'package:quest_health_ledger/src/widgets/custom_circular_progress_indicator.dart';
import 'dart:math';

import '../../../providers/theme_service_provider.dart';
import 'elapsed_time_widget.dart';
import 'fasting_time_widget.dart';
import 'start_end_time_page.dart';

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
      Future.delayed(const Duration(seconds: 1)).then((_){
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
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color primaryBgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    return Column(
      children: [
        Expanded(
          child: Card(
            elevation: 0,
              color: primaryBgColor,
              margin: EdgeInsets.only(bottom: 10),
              /*width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: primaryBgColor
                // color:  AppColors.primaryBgColor,
              ),*/
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              // padding: const EdgeInsets.all(20),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomCircularProgressIndicator(
                    radius: 160,
                    lineWidth: 40,
                    percent: currentFast != null ? elapsedTimePercentage(): 0.0,
                    backgroundColor: Colors.white,
                    progressColor: isDarkTheme ? AppColors.progressBlueColor : AppColors.progressRedColor,),
                  Center(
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
                              ? FastingTimeWidget(toggleCard: _toggleCard, currentFast: currentFast, isDarkTheme: isDarkTheme)
                              : Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.identity()..rotateY(pi),
                              child: ElapsedTimeWidget(toggleCard: _toggleCard, currentFast: currentFast,)
                          ),
                        );
                      },
                    ),)
                ],
              )

          ),
        ),
        Card(
          elevation: 0,
          color: primaryBgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          // width: double.infinity,
          margin: const EdgeInsets.only(bottom: 10),
          /*decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: primaryBgColor,
          ),*/
          child:  IntrinsicHeight(
            child: Consumer<FastingProvider>(
              builder: (context, fastingProvider, _) {
                return Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                                onTap: () =>
                                    onStartAndEndTimeTap(comingForStart: true),
                                child: const Text(
                                  "Start Time",
                                  style: TextStyle(
                                      fontSize: 20,),
                                )),
                            // const Text("Start Time", style: TextStyle(fontSize: 20, color: Colors.white)),
                            const SizedBox(height: 2),
                            fastingProvider.startingTime.isNotEmpty
                                ? Text(
                              fastingProvider.startingTime,
                                    style: const TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.w600),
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
                            const Text("Today", style: TextStyle(fontSize: 20,)),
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
                            GestureDetector(
                                onTap: () =>
                                    onStartAndEndTimeTap(comingForStart: false),
                                child: const Text(
                                  "End Time",
                                  style: TextStyle(
                                      fontSize: 20,),
                                )),
                            fastingProvider.endingTime.isNotEmpty
                                ? Text(
                              fastingProvider.endingTime,
                              style: const TextStyle(fontSize: 30,  fontWeight: FontWeight.w600),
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
                            const Text("Tomorrow", style: TextStyle(fontSize: 20,)),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: primaryBgColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(vertical: 15)
            ),
            onPressed: currentFast != null ? ()=> endFast(isCancelled: true) : startNewFast,
            child: Text(currentFast != null ? 'END FAST' : 'START FAST',
                style:  TextStyle(fontSize: 21, fontFamily: fontFamilyHelvetica, color: isDarkTheme ? Colors.white : Colors.black)),
          ),
        ),
      ],
    );
  }


  void _toggleCard() {
    if (showElapsedTime) {
      _controller.forward(); // Animate forward to flip
    } else {
      _controller.reverse(); // Animate backward to flip back
    }
    setState((()=> showElapsedTime = !showElapsedTime));
  }

  /// Load FastModel from SharedPreferences
  Future<void> loadFast() async {
    final fastingList = fastingProvider.fastingList.where((fast)=> fast.status == 'running').toList();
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
    bool? isEnd =  await showMaterialModalBottomSheet(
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

  void onStartAndEndTimeTap({required bool comingForStart}) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600), // Adjust duration as needed
        reverseTransitionDuration: const Duration(milliseconds: 600), // Ensures the same duration when popping
        pageBuilder: (context, animation, secondaryAnimation) =>  StartEndTimePage(comingForStartTime: comingForStart,),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, -1), // Start from up
              end: const Offset(0, 0),    // End at normal position
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut, // Smooth transition
            )),
            child: child,
          );
        },
      ),
    );
  }
}
