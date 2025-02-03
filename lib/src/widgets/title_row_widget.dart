import 'package:flutter/material.dart';
import '../res/app_text_styles.dart';

class TitleRowWidget extends StatelessWidget{
  final String title;
  final String pageTitle;

  const TitleRowWidget({super.key, this.title = 'QUEST', required this.pageTitle});
  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.headingTextStyle),
        Text(pageTitle, style: const TextStyle(fontSize: 24, color: Colors.white),)
      ],
    );
  }

}