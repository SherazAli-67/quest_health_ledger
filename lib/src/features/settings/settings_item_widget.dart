import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../res/app_colors.dart';
import '../../res/app_icons.dart';

class SettingsItemWidget extends StatefulWidget{
  final String title;
  final Widget expandedWidget;
  final bool isExpandable;
  final bool isDarkTheme;
  const SettingsItemWidget({super.key, required this.title, required this.expandedWidget, this.isExpandable = true, required this.isDarkTheme});

  @override
  State<SettingsItemWidget> createState() => _SettingsItemWidgetState();
}

class _SettingsItemWidgetState extends State<SettingsItemWidget> {
  bool viewMore = false;
  @override
  Widget build(BuildContext context) {
    Color primaryBgColor = widget.isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    Color textIconColor = widget.isDarkTheme ? Colors.white : Colors.black;
    return widget.isExpandable ? ExpansionTile(
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      onExpansionChanged: (val)=> setState(()=> viewMore = val),
      collapsedBackgroundColor: primaryBgColor,
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10)
      ),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
      ),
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
    ) : _buildCollapsedWidget(primaryBgColor: primaryBgColor, textIconColor: textIconColor);
  }

  _buildCollapsedWidget({required Color primaryBgColor, required Color textIconColor}) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: primaryBgColor, // Dark background color
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title, style: TextStyle(fontSize: 18, color: textIconColor)),
            Icon(Icons.arrow_forward, color: textIconColor,)
          ],
        ),
      ),
    );
  }
}