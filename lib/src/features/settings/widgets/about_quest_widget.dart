import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/widgets/bullet_point_text_item.dart';

class AboutQuestWidget extends StatelessWidget{
  const AboutQuestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color textIconColor = isDarkTheme ? Colors.white : Colors.black;
    return  SingleChildScrollView(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(aboutUs1, style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          const SizedBox(height: 10,),
          Text(aboutUsHeading1, style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor, decoration: TextDecoration.underline),),
          Text(aboutUsHeading1Description,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          BulletPointTextItem(aboutUsHeading1DescriptionBulletPoints, isDarkTheme),
          const SizedBox(height: 10,),
          Text(aboutUsHeading2, style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor, decoration: TextDecoration.underline),),
          Text(aboutUsHeading2Description,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),

          const SizedBox(height: 10,),
          Text(aboutUsHeading3, style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor, decoration: TextDecoration.underline),),
          Text(aboutUs3Description,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),

          const SizedBox(height: 10,),
          Text(aboutUsHeading4, style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor, decoration: TextDecoration.underline),),
          Text(aboutUsHeading4Description,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          const SizedBox(height: 50,),
        ],
      )
    );
  }
}