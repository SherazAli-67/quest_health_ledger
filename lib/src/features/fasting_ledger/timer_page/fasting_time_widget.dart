import 'package:flutter/material.dart';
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
          child: Image.asset(AppIcons.icTimeRemaining, height: 45,color: Colors.white,),
        ),
        const SizedBox(height: 5),
        Text("Remaining", style: AppTextStyles.headingTextStyle.copyWith(fontWeight: FontWeight.w500)),
        currentFast != null ? Text(
            '${currentFast!.remainingTime.inHours}:${(currentFast!.remainingTime.inMinutes % 60).toString().padLeft(2, '0')}:${(currentFast!.remainingTime.inSeconds % 60).toString().padLeft(2, '0')}',
            style: AppTextStyles.titleLargeTextStyle) :
        const Text("16:00:00", style: AppTextStyles.titleLargeTextStyle),
         Text("16:8 Fast",  style: AppTextStyles.headingTextStyle.copyWith(fontWeight: FontWeight.w500)),
      ],
    );
  }

}