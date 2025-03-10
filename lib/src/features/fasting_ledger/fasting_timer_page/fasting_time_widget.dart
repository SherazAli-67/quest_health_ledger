import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
        key: const ValueKey('FastingTime'), // Unique Key
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: toggleCard,
            child: SvgPicture.asset(
              AppIcons.icToggle,
              height: 40,
              colorFilter:  ColorFilter.mode( isDarkTheme ? Colors.white : Colors.black, BlendMode.srcIn),
            ),
          ),
          Text("Remaining",
              style: AppTextStyles.subHeadingTextStyle
                  .copyWith(fontFamily: fontFamilyHelvetica,)),
          currentFast != null
              ? _buildRemainingWidget(duration, fastingServiceProvider)
              : Text('${duration.inHours}:00:00', style: AppTextStyles.titleLargeTextStyle),
          Text('$selectedPlan Fast',
              style: AppTextStyles.subHeadingTextStyle
                  .copyWith(fontFamily: fontFamilyHelvetica,)),
        ],
      );
    });
  }

  Text _buildRemainingWidget(Duration duration, FastingProvider fastingProvider) {
    if (fastingProvider.startingTime != null && fastingProvider.endingTime != null) {
      DateTime now = DateTime.now();
      DateTime startingTime = fastingProvider.startingTime!;
      DateTime endingTime = fastingProvider.endingTime!;

      // Check if fasting has started
      if (now.isBefore(startingTime)) {
        debugPrint("Fasting has not started yet.");
      }
      // Check if fasting is ongoing
      else if (now.isAfter(startingTime) && now.isBefore(endingTime)) {
        Duration remainingDuration = endingTime.difference(now);

        int hours = remainingDuration.inHours;
        String minutes = (remainingDuration.inMinutes % 60).toString().padLeft(2, '0');
        String seconds = (remainingDuration.inSeconds % 60).toString().padLeft(2, '0');

        return Text(
            '$hours:$minutes:$seconds',
            style: AppTextStyles.titleLargeTextStyle.copyWith(fontFamily: fontFamilyHelvetica));
      }
      else {
        debugPrint("Fasting time is over.");
      }
    }
    /*DateTime startDateTime = fastingProvider.startingTime ?? currentFast!.startDateTime;
    DateTime endDateTime = fastingProvider.endingTime ?? currentFast!.endDateTime;
*/

    Duration remainingDuration = FastingHelper.calculateRemainingTime(currentFast!.startDateTime, duration);

    return Text(
            '${remainingDuration.inHours}:${(remainingDuration.inMinutes % 60).toString().padLeft(2, '0')}:${(remainingDuration.inSeconds % 60).toString().padLeft(2, '0')}',
            style: AppTextStyles.titleLargeTextStyle.copyWith(fontFamily: fontFamilyHelvetica));
  }
}