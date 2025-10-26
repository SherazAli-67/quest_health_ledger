import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/helpers/fasting_helper.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';

import '../../../models/fast_model.dart';
import '../../../res/app_icons.dart';

class FastingTimeWidget extends StatelessWidget{
  const FastingTimeWidget({super.key, required this.toggleCard, this.currentFast, required this.isDarkTheme});
  final VoidCallback toggleCard;
  final FastModel? currentFast;
  final bool isDarkTheme;
  @override
  Widget build(BuildContext context) {
    return Consumer<FastingProvider>(builder: (ctx, fastingServiceProvider, _){
      String selectedPlan = fastingServiceProvider.selectedPlan;
      Duration duration = FastingHelper.getFastingDuration(selectedPlan);
      return Column(
        key: const ValueKey('RemainingTime'), // Unique Key
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: toggleCard,
            child: Image.asset(
              AppIcons.icTogglePng,
              height: 45,
              color: isDarkTheme ? Colors.white : Colors.black
              // colorFilter:  ColorFilter.mode(isDarkTheme ? Colors.white : Colors.black, BlendMode.srcIn),
            ),
          ),
          Text("Remaining",
              style: AppTextStyles.subHeadingTextStyle
                  .copyWith(fontFamily: fontFamilyHelvetica,)),
          currentFast != null
              ? _buildRemainingWidget(fastingServiceProvider)
              : Text('${duration.inHours}:00:00', style: AppTextStyles.titleLargeTextStyle),
          Text('$selectedPlan Fast',
              style: AppTextStyles.subHeadingTextStyle
                  .copyWith(fontFamily: fontFamilyHelvetica,)),
        ],
      );
    });
  }

  Text _buildRemainingWidget(FastingProvider fastingProvider) {
    if (fastingProvider.startingTime != null && fastingProvider.endingTime != null) {
      DateTime now = DateTime.now();
      DateTime startingTime = fastingProvider.startingTime!;
      DateTime endingTime = fastingProvider.endingTime!;

      /*
      * flutter: Difference: 16:00:00.000000
flutter: Difference From Start: 15:57:34.202175
      * */
      // debugPrint("Difference: ${endingTime.difference(startingTime)}");
      // debugPrint("Difference From Start: ${endingTime.difference(now)}");

      final totalDuration = endingTime.difference(startingTime);
      //Total Duration - Elapsed time
      final elapsedTime = now.difference(startingTime);

      // debugPrint("Total: $totalDuration, Elapsed: ${now.difference(startingTime)}, Remaining: ${totalDuration - elapsedTime}");
      // debugPrint("Elapsed time: ${totalDuration - elapsedTime}");
     /* if (now.isAfter(endingTime)) {
        debugPrint("Fasting time is over.");
        return Text(
          "00:00:00",
          style: AppTextStyles.titleLargeTextStyle.copyWith(fontFamily: 'Helvetica'),
        );
      }

      if (now.isBefore(startingTime)){

        debugPrint("Fasting time has not started yet.");
        Duration remainingDuration = endingTime.difference(startingTime);

        int hours = remainingDuration.inHours;
        String minutes = (remainingDuration.inMinutes % 60).toString().padLeft(2, '0');
        String seconds = (remainingDuration.inSeconds % 60).toString().padLeft(2, '0');

        return Text(
          '$hours:$minutes:$seconds',
          style: AppTextStyles.titleLargeTextStyle.copyWith(fontFamily: 'Helvetica'),
        );
      }*/

      // Calculate remaining time based on endingTime and now.
      Duration remainingDuration = totalDuration - elapsedTime;

      int hours = remainingDuration.inHours;
      String minutes = (remainingDuration.inMinutes % 60).toString().padLeft(2, '0');
      String seconds = (remainingDuration.inSeconds % 60).toString().padLeft(2, '0');

      return Text(
        '$hours:$minutes:$seconds',
        style: AppTextStyles.titleLargeTextStyle.copyWith(fontFamily: 'Helvetica'),
      );
    }

    // Default case: Return zero time if fasting times are null
    return Text(
      "00:00:00",
      style: AppTextStyles.titleLargeTextStyle.copyWith(fontFamily: 'Helvetica'),
    );
  }
}