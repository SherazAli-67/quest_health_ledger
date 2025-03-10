import 'package:flutter/material.dart';

import '../res/app_strings.dart';

class BulletPointTextItem extends StatelessWidget {
  const BulletPointTextItem(this.texts, this.isDarkTheme, {super.key});
  final List<String> texts;
  final bool isDarkTheme;
  @override
  Widget build(BuildContext context) {
    var widgetList = <Widget>[];
    for (var text in texts) {
      // Add list item
      widgetList.add(Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text("\t\t•  "),
          Expanded(
            child: Text(text, style:  TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: isDarkTheme ? Colors.white : Colors.black),),
          ),
        ],
      ));
      // Add space between items
      widgetList.add(const SizedBox(height: 3.0));
    }

    return Column(children: widgetList);
  }
}