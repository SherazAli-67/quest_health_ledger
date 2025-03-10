import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/res/app_descriptive_strings.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/widgets/bullet_point_text_item.dart';

class AboutQuestWidget extends StatelessWidget{
  const AboutQuestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color textIconColor = isDarkTheme ? Colors.white : Colors.black;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppDescriptiveStrings.aboutUs1, style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          const SizedBox(height: 10,),
          Text(AppDescriptiveStrings.aboutUsHeading1, style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor, decoration: TextDecoration.underline),),
          Text(AppDescriptiveStrings.aboutUsHeading1Description1,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          BulletPointTextItem(AppDescriptiveStrings.aboutUsHeading1Description1BulletPoints, isDarkTheme),
          const SizedBox(height: 10,),

          Text(AppDescriptiveStrings.aboutUsHeading1Description2,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          BulletPointTextItem(AppDescriptiveStrings.aboutUsHeading1Description2BulletPoints, isDarkTheme),
          const SizedBox(height: 10,),

          Text(AppDescriptiveStrings.aboutUsHeading1Description3,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          BulletPointTextItem(AppDescriptiveStrings.aboutUsHeading1Description3BulletPoints, isDarkTheme),
          const SizedBox(height: 10,),

          Text(AppDescriptiveStrings.aboutUsHeading1Description4,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          const SizedBox(height: 10,),

          Text(AppDescriptiveStrings.aboutUsHeading1Description5,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          const SizedBox(height: 10,),


          Text('\n${AppDescriptiveStrings.aboutUsHeading2}', style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor, decoration: TextDecoration.underline),),
          Text(AppDescriptiveStrings.aboutUsHeading2Description,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),

          const SizedBox(height: 10,),
          Text(AppDescriptiveStrings.aboutUsHeading3, style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor, decoration: TextDecoration.underline),),
          Text(AppDescriptiveStrings.aboutUs3Description,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),

          const SizedBox(height: 10,),
          Text(AppDescriptiveStrings.aboutUsHeading4, style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor, decoration: TextDecoration.underline),),
          Text(AppDescriptiveStrings.aboutUsHeading4Description,  style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          const SizedBox(height: 50,),
        ],
      )
    );
  }
}