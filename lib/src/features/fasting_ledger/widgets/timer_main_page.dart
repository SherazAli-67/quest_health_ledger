import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';
class TimerMainPage extends StatelessWidget{
  const TimerMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.primaryBgColor
          ),
          padding: const EdgeInsets.all(15),
          child:  Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: Colors.white,
                radius: 150,
                child: CircleAvatar(
                  backgroundColor: AppColors.primaryBgColor,
                  radius: 130,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppIcons.icTimeRemaining, height: 45,),
                        const SizedBox(height: 5,),
                        const Text("Remaining", style: AppTextStyles.headingTextStyle,),
                        // const SizedBox(height: 10,),
                        const Text("16:00:00", style: AppTextStyles.titleLargeTextStyle,),
                        const Text("16:8 Fast", style: AppTextStyles.headingTextStyle,),

                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.primaryBgColor
          ),
          child: const IntrinsicHeight(
            child: Row(

              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Start Time", style: AppTextStyles.subHeadingTextStyle,),
                        SizedBox(height: 2,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('- - ', style: AppTextStyles.headingTextStyle,),
                            Text(': ', style: AppTextStyles.headingTextStyle,),
                            Text('- -', style: AppTextStyles.headingTextStyle,),

                          ],
                        ),
                        SizedBox(height: 2,),
                        Text("Today", style: AppTextStyles.subHeadingTextStyle,),
                      ],
                    ),
                  ),
                ),
                VerticalDivider(),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("End Time", style: AppTextStyles.subHeadingTextStyle,),
                        SizedBox(height: 2,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('- - ', style: AppTextStyles.headingTextStyle,),
                            Text(': ', style: AppTextStyles.headingTextStyle,),
                            Text('- -', style: AppTextStyles.headingTextStyle,),

                          ],
                        ),
                        SizedBox(height: 2,),
                        Text("Tomorrow", style: AppTextStyles.subHeadingTextStyle,),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 75,
          width: double.infinity,
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBgColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                ),
                // padding: EdgeInsets.all(20)
              ),
              onPressed: (){}, child: const Text('Start Fasting', style: AppTextStyles.headingTextStyle,)),
        ),
      ],
    );
  }


}