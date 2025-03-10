import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';

import '../../../res/app_icons.dart';
import '../../../res/app_text_styles.dart';

class ElapsedTimeWidget extends StatelessWidget{
  const ElapsedTimeWidget({super.key, required this.toggleCard, this.currentFast});
  final VoidCallback toggleCard;
  final FastModel? currentFast;

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    FastingProvider fastingProvider =  Provider.of<FastingProvider>(context);
    Color textIconColor = isDarkTheme ? Colors.white : Colors.black;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      key: const ValueKey('ElapsedTime'), // Unique Key
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: toggleCard,
          child: SvgPicture.asset(
            AppIcons.icToggle,
            height: 45,
            colorFilter:  ColorFilter.mode(textIconColor, BlendMode.srcIn),
          ),
        ),
        Text("Elapsed",
            style: AppTextStyles.subHeadingTextStyle
                .copyWith(color: textIconColor)),

        
        currentFast != null
            ? _buildElapsedTimeWidget(fastingProvider, textIconColor)
            : const Text("00:00:00", style: AppTextStyles.titleLargeTextStyle),
         Text("${fastingProvider.selectedPlan} Fast",  style: AppTextStyles.subHeadingTextStyle.copyWith(color: textIconColor)),
      ],
    );
  }


  Widget _buildElapsedTimeWidget(FastingProvider fastingProvider, Color textIconColor) {

    final now = DateTime.now();
    DateTime startDateTime = fastingProvider.startingTime ?? currentFast!.startDateTime;

    final elapsedTime = now.difference(startDateTime);

    return Text(
      '${elapsedTime.inHours}:${(elapsedTime.inMinutes % 60).toString().padLeft(2, '0')}:${(elapsedTime.inSeconds % 60).toString().padLeft(2, '0')}', style: AppTextStyles.titleLargeTextStyle.copyWith(color: textIconColor),);
  }
}