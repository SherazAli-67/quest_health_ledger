import 'package:flutter/material.dart';

class QuestCustomTabWidget extends StatelessWidget{
  const QuestCustomTabWidget({super.key,
    required this.selectedTabIndex,
    required  this.tabIndex,
    required  this.title,
    this.isExpandedView = false,
    required  this.onTap,});

  final int selectedTabIndex;
  final int tabIndex;
  final String title;
  final VoidCallback onTap;
  final bool isExpandedView;

  @override
  Widget build(BuildContext context) {
    bool isSelected = tabIndex == selectedTabIndex || isExpandedView;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
        margin: const EdgeInsets.all(5),
        decoration: isSelected ? BoxDecoration(
            borderRadius: BorderRadius.circular(8), color: Colors.white) : null,
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 15, color: isSelected ? Colors.black : Colors.white),
        ),
      ),
    );
  }

}