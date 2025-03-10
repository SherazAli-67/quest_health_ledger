import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/widgets/delete_entry_page.dart';
import '../../../helpers/date_time_helper.dart';
import '../../../helpers/page_open_helper.dart';
import '../../../models/fast_model.dart';
import '../../../res/app_colors.dart';
import '../../../res/app_icons.dart';
import '../../../res/app_text_styles.dart';

class FastingLedgerItem extends StatefulWidget{
  final String monthKey;
  final List<FastModel> monthFasts;
  const FastingLedgerItem({super.key, required this.monthKey,required this.monthFasts});

  @override
  State<FastingLedgerItem> createState() => _FastingLedgerItemState();
}

class _FastingLedgerItemState extends State<FastingLedgerItem> {
  bool viewMore = false;
  late bool isDarkTheme;
  FastModel? slidingFast; // Track the currently sliding item
  late FastingProvider fastingProvider;
  @override
  Widget build(BuildContext context) {
    isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    fastingProvider = Provider.of<FastingProvider>(context);
    bool isExpanded = fastingProvider.isExpanded(widget.monthKey);

    return AnimatedCrossFade(firstChild: _buildCollapsedWidget(widget.monthKey),
      secondChild: _buildExpandedWidget(widget.monthKey),
      crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
      duration: const Duration(milliseconds: 400),);
  }

 Widget _buildCollapsedWidget(String key) {
    return GestureDetector(
      onTap: () => fastingProvider.toggleExpanded(key),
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
              colorFilter: ColorFilter.mode( isDarkTheme ? Colors.white : Colors.black, BlendMode.srcIn),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedWidget(String month) {
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    return Column(
      children: [
        _buildCollapsedWidget(month),
        const SizedBox(height: 10,),
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: widget.monthFasts.map((fast) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child:Slidable(
                    endActionPane: ActionPane(
                      extentRatio: 0.16, // Adjust width
                      motion: const BehindMotion(),
                      children: [
                        SlidableAction(
                          onPressed: (context) {
                            PageOpenHelper.openPageFromBottom(
                                context: context,
                                child: DeleteEntryPage(
                                    title: "QUEST*",
                                    subTitle: "FASTING LEDGER",
                                    onConfirmTap: () => fastingProvider.removeFastFromLedgers(fast)));
                          },
                          backgroundColor: AppColors.darkRedColor, // Red background
                          foregroundColor: Colors.white,
                          icon: Icons.cancel_outlined, // Close (X) icon
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(10),
                            bottomRight: Radius.circular(10),
                          ),

                        ),
                      ],
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                      decoration: BoxDecoration(
                        color:  bgColor, // Dark background color
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(DateTimeHelper.getLedgerFastDate(fast.endDateTime),
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500,fontFamily: fontFamilyHelvetica)),
                          Text(
                              '${elapsedTime(fast).inHours}:${elapsedTime(fast).inMinutes % 60}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              )),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        )
      ],
    );
  }

  Duration  elapsedTime(FastModel fast) {
    return fast.endDateTime.difference(fast.startDateTime);
  }
}