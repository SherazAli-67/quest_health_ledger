import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import '../../res/app_colors.dart';
import '../../res/app_icons.dart';

class SettingsItemWidget extends StatefulWidget{
  final String title;
  final Widget expandedWidget;
  final bool isExpandable;
  final bool isDarkTheme;
  final VoidCallback? onTap;
  const SettingsItemWidget({super.key, required this.title, required this.expandedWidget, this.isExpandable = true, required this.isDarkTheme, this.onTap});

  @override
  State<SettingsItemWidget> createState() => _SettingsItemWidgetState();
}

class _SettingsItemWidgetState extends State<SettingsItemWidget> {
  bool viewMore = false;
  @override
  Widget build(BuildContext context) {
    Color primaryBgColor = widget.isDarkTheme ? AppColors.nonActiveBtnColor : AppColors.primaryBgColorWhite;
    Color textIconColor = widget.isDarkTheme ? Colors.white : Colors.black;
    return widget.isExpandable
        ? ExpansionTile(
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      onExpansionChanged: (val)=> setState(()=> viewMore = val),
      collapsedBackgroundColor: primaryBgColor,
      collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      backgroundColor: primaryBgColor,
      expansionAnimationStyle: AnimationStyle(
        duration: const Duration(milliseconds: 600)
      ),
      title: Text(
        widget.title,
        style:  TextStyle(fontSize: 18, color: textIconColor),
      ),
      // subtitle: Divider(),
      trailing: SvgPicture.asset(
        AppIcons.icTimeRemaining,
        height: 25,
        colorFilter:  ColorFilter.mode(textIconColor, BlendMode.srcIn),
      ),
      children: [
        if(viewMore)
          const Divider(),
        widget.expandedWidget,
      ],
    )
        : _buildCollapsedWidget(primaryBgColor: primaryBgColor, textIconColor: textIconColor);
  }

  _buildCollapsedWidget({required Color primaryBgColor, required Color textIconColor}) {
    return GestureDetector(

      child: Container(
        padding: const EdgeInsets.only(left: 10, right: 15, top: 3, bottom: 3),
        decoration: BoxDecoration(
          color: primaryBgColor, // Dark background color
          borderRadius: BorderRadius.circular(10),
        ),
        child: IconButton(onPressed: widget.onTap, icon: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title, style: TextStyle(fontSize: 18, color: textIconColor, fontFamily: fontFamilyHelvetica, fontWeight: FontWeight.w500)),
            Icon(Icons.arrow_forward, color: textIconColor,)
          ],
        ),)
      ),
    );
  }
}