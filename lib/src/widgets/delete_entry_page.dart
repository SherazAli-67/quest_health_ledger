import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import '../res/app_icons.dart';
import '../res/app_text_styles.dart';

class DeleteEntryPage extends StatelessWidget{
  const DeleteEntryPage({super.key, required this.title, required this.subTitle, required this.onConfirmTap, this.isEndFast = false});

  final String title;
  final String subTitle;
  final VoidCallback onConfirmTap;
  final bool isEndFast;
  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color textIconColor = isDarkTheme ? Colors.white : Colors.black;
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          isDarkTheme
              ? Image.asset(AppIcons.icSnake)
              : Image.asset(
                  AppIcons.icSnake,
                  color: Colors.grey,
                ),
          Container(
            height: double.infinity,
            color: isDarkTheme ? Colors.black.withOpacity(0.83) : Colors.white.withOpacity(0.83) ,
          ),
           Positioned(
            top: 60,
            right: 20,
            left: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: AppTextStyles.headingTextStyle),
                Text(subTitle, style: TextStyle(fontSize: 24, color: isDarkTheme ? Colors.white : Colors.black),)
              ],
            ),),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: isEndFast
                ? _buildEndFastWidget(context)
                :_buildDeleteEntryWidget(context),
          ),
           Positioned(
              bottom:40,
              child: Text("ACME X LLCS", style:TextStyle( fontSize: 14, fontWeight: FontWeight.w600, color: textIconColor),))
        ],
      ),
    );
  }

  Column _buildEndFastWidget(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Are you sure you want to end your fast", style: TextStyle(fontSize: 35, fontWeight: FontWeight.w500), textAlign: TextAlign.center,),
        const SizedBox(height: 30,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: (){
                Navigator.pop(context, false);
              },
              style: ElevatedButton.styleFrom(
                elevation: 0,
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(color: Color(0xFFD4D4D4), width: 1), // 1px border
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25)
              ), child: const Text("CANCEL",style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500, color: Colors.black),),
            ),
            ElevatedButton(
              onPressed: (){
                onConfirmTap();
                Navigator.pop(context, false);
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[800],
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25)
              ), child: const Text("END FAST",style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600, color: Colors.white),),
            )
          ],
        ),
      ],
    );
  }

  Widget _buildDeleteEntryWidget(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Are you sure you want to delete this entry",
          style: TextStyle(fontSize: 35, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
        const SizedBox(
          height: 30,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              style: ElevatedButton.styleFrom(
                elevation: 0,
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),

                  side: const BorderSide(color: Color(0xFFD4D4D4), width: 1), // 1px border
                  padding:
                      const EdgeInsets.symmetric(vertical: 20, horizontal: 25)),
              child: const Text(
                "CANCEL",
                style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w500,
                    color: Colors.black),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                onConfirmTap();
                Navigator.pop(context, false);
              },
              style: ElevatedButton.styleFrom(
                elevation: 0,
                  backgroundColor: Colors.red[800],
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  padding:
                      const EdgeInsets.symmetric(vertical: 20, horizontal: 25)),
              child: const Text(
                "DELETE",
                style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                    color: Colors.white),
              ),
            )
          ],
        ),
      ],
    );
  }

}