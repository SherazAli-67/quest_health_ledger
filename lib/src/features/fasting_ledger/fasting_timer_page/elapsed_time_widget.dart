import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';

import '../../../res/app_icons.dart';
import '../../../res/app_text_styles.dart';

class ElapsedTimeWidget extends StatelessWidget{
  const ElapsedTimeWidget({super.key, required this.toggleCard, this.currentFast});
  final VoidCallback toggleCard;
  final FastModel? currentFast;
  @override
  Widget build(BuildContext context) {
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
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ),
         Text("Elapsed",  style: AppTextStyles.headingTextStyle.copyWith(fontWeight: FontWeight.w500, color: Colors.white)),
        currentFast != null && currentFast!.remainingTime > Duration.zero
            ? Text(
            '${elapsedTime.inHours}:${(elapsedTime.inMinutes % 60).toString().padLeft(2, '0')}:${(elapsedTime.inSeconds % 60).toString().padLeft(2, '0')}',
                style: AppTextStyles.titleLargeTextStyle)
            : const Text("00:00:00", style: AppTextStyles.titleLargeTextStyle),
         Text("16:8 Fast",  style: AppTextStyles.headingTextStyle.copyWith(fontWeight: FontWeight.w500, color: Colors.white)),
      ],
    );
  }

  Duration get elapsedTime {
    final DateTime now = DateTime.now();
    return now.difference(currentFast!.startDateTime);
  }
}