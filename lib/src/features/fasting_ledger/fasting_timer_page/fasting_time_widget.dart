import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';

import '../../../models/fast_model.dart';
import '../../../res/app_icons.dart';

class FastingTimeWidget extends StatelessWidget{
  const FastingTimeWidget({super.key, required this.toggleCard, this.currentFast});
  final VoidCallback toggleCard;
  final FastModel? currentFast;
  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('FastingTime'), // Unique Key
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: toggleCard,
          child: SvgPicture.asset(AppIcons.icToggle, height: 40, colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),),
        ),
        Text("Remaining", style: AppTextStyles.headingTextStyle.copyWith(fontWeight: FontWeight.w500, color: Colors.white)),
        currentFast != null
            ? Text(
                '${currentFast!.remainingTime.inHours}:${(currentFast!.remainingTime.inMinutes % 60).toString().padLeft(2, '0')}:${(currentFast!.remainingTime.inSeconds % 60).toString().padLeft(2, '0')}',
                style: AppTextStyles.titleLargeTextStyle)
            : const Text("16:00:00", style: AppTextStyles.titleLargeTextStyle),
        Text("16:8 Fast",  style: AppTextStyles.headingTextStyle.copyWith(fontWeight: FontWeight.w500,  color: Colors.white)),
      ],
    );
  }

}