import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
            ? Text(
                '${currentFast!.remainingTime.inHours}:${(currentFast!.remainingTime.inMinutes % 60).toString().padLeft(2, '0')}:${(currentFast!.remainingTime.inSeconds % 60).toString().padLeft(2, '0')}',
                style: AppTextStyles.titleLargeTextStyle.copyWith(fontFamily: fontFamilyHelvetica))
            : const Text("16:00:00", style: AppTextStyles.titleLargeTextStyle),
        Text("16:8 Fast",
            style: AppTextStyles.subHeadingTextStyle
                .copyWith(fontFamily: fontFamilyHelvetica,)),
      ],
    );
  }

}