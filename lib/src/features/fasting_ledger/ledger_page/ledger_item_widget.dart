import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../helpers/date_time_helper.dart';
import '../../../models/fast_model.dart';
import '../../../res/app_colors.dart';
import '../../../res/app_icons.dart';
import '../../../res/app_text_styles.dart';

class LedgerItemWidget extends StatefulWidget{
  final String monthKey;
  final List<FastModel> monthFasts;
  const LedgerItemWidget({super.key, required this.monthKey,required this.monthFasts});

  @override
  State<LedgerItemWidget> createState() => _LedgerItemWidgetState();
}

class _LedgerItemWidgetState extends State<LedgerItemWidget> {
  bool viewMore = false;
  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(firstChild: _buildCollapsedWidget(widget.monthKey),
      secondChild: _buildExpandedWidget(widget.monthKey),
      crossFadeState: viewMore ? CrossFadeState.showSecond : CrossFadeState.showFirst,
      duration: const Duration(milliseconds: 400),);
  }

  _buildCollapsedWidget(String key) {
    return GestureDetector(
      onTap: () => setState(() => viewMore = !viewMore),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(key, style: AppTextStyles.headingTextStyle.copyWith(fontWeight: FontWeight.w500),),
            SvgPicture.asset(
              AppIcons.icTimeRemaining,
              height: 25,
              colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            )
          ],
        ),
      ),
    );
  }

  _buildExpandedWidget(String month) {
    return Column(
      children: [
        _buildCollapsedWidget(month),
        const SizedBox(height: 10,),
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: widget.monthFasts.map((item) {
              return Container(
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                    color: AppColors.primaryBgColor,
                    borderRadius: BorderRadius.circular(10)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(DateTimeHelper.getLedgerFastDate(item.endDateTime),
                        style: AppTextStyles.subHeadingTextStyle),
                    Text('${elapsedTime(item).inHours}:${elapsedTime(item).inMinutes%60}', style: const TextStyle(fontSize: 20,color: Colors.white,)),

                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Duration  elapsedTime(FastModel fast) {

    return fast.endDateTime.difference(fast.startDateTime);
  }
}