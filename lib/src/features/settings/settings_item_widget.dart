import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../res/app_colors.dart';
import '../../res/app_icons.dart';

class SettingsItemWidget extends StatefulWidget{
  final String title;
  final Widget expandedWidget;
  final bool isExpandable;
  const SettingsItemWidget({super.key, required this.title, required this.expandedWidget, this.isExpandable = true});

  @override
  State<SettingsItemWidget> createState() => _SettingsItemWidgetState();
}

class _SettingsItemWidgetState extends State<SettingsItemWidget> {
  bool viewMore = false;
  @override
  Widget build(BuildContext context) {

    return widget.isExpandable ? ExpansionTile(
      onExpansionChanged: (val)=> setState(()=> viewMore = val),
      collapsedBackgroundColor: AppColors.primaryBgColor,
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10)
      ),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
      ),
      backgroundColor: AppColors.primaryBgColor,
      expansionAnimationStyle: AnimationStyle(
        duration: const Duration(milliseconds: 600)
      ),
      title: Text(
        widget.title,
        style: const TextStyle(fontSize: 18, color: Colors.white),
      ),
      // subtitle: Divider(),
      trailing: SvgPicture.asset(
        AppIcons.icTimeRemaining,
        height: 25,
        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
      ),
      children: [
        if(viewMore)
          const Divider(),
        widget.expandedWidget,
      ],
    ) : _buildCollapsedWidget();
  }

  _buildCollapsedWidget() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: AppColors.primaryBgColor, // Dark background color
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title, style: const TextStyle(fontSize: 18, color: Colors.white)),
            const Icon(Icons.arrow_forward, color: Colors.white,)
          ],
        ),
      ),
    );
  }
}