import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/theme_service_provider.dart';
import '../res/app_colors.dart';

class QuestCustomTabWidget extends StatelessWidget{
  const QuestCustomTabWidget({super.key,
    required this.selectedTabIndex,
    required  this.tabIndex,
    required  this.title,
    this.isExpandedView = false,
    required this.onTap,
  });

  final int selectedTabIndex;
  final int tabIndex;
  final String title;
  final VoidCallback onTap;
  final bool isExpandedView;

  @override
  Widget build(BuildContext context) {
    bool isSelected = tabIndex == selectedTabIndex || isExpandedView;

    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color bgColor = isDarkTheme ? Colors.white : Colors.black;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
        margin: const EdgeInsets.all(5),
        decoration: isSelected ? BoxDecoration(
            borderRadius: BorderRadius.circular(8), color: bgColor) : null,
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 15, color:

          isSelected && isDarkTheme ? Colors.black : isSelected && !isDarkTheme ? Colors.white : isDarkTheme ? Colors.white : Colors.black),
        ),
      ),
    );
  }

}