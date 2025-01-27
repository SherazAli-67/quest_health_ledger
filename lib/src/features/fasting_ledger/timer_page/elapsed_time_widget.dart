import 'package:flutter/cupertino.dart';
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
      key: const ValueKey('ElapsedTime'), // Unique Key
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: toggleCard,
          child: Image.asset(AppIcons.icTimeRemaining, height: 45),
        ),
        const SizedBox(height: 5),
         Text("Elapsed",  style: AppTextStyles.headingTextStyle.copyWith(fontWeight: FontWeight.w500)),
        currentFast != null && currentFast!.remainingTime > Duration.zero
            ? Text(
            '${elapsedTime.inHours}:${(elapsedTime.inMinutes % 60).toString().padLeft(2, '0')}:${(elapsedTime.inSeconds % 60).toString().padLeft(2, '0')}',
                style: AppTextStyles.titleLargeTextStyle)
            : const Text("00:00:00", style: AppTextStyles.titleLargeTextStyle),
         Text("16:8 Fast",  style: AppTextStyles.headingTextStyle.copyWith(fontWeight: FontWeight.w500)),
      ],
    );
  }

  Duration get elapsedTime {
    final DateTime now = DateTime.now();
    return now.difference(currentFast!.startDateTime);
  }
}