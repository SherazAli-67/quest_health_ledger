import 'package:flutter/material.dart';
import '../res/app_strings.dart';

class CancelSaveButton extends StatelessWidget {
  const CancelSaveButton({
    super.key,
    required this.isDarkTheme,
    required this.onSaveTap,
  });

  final bool isDarkTheme;
  final VoidCallback onSaveTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 0,
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                  side: const BorderSide(color: Color(0xFFD4D4D4), width: 1), // 1px border
                )
            ),
            onPressed: ()=> Navigator.of(context).pop(),
            child: const Text(
              'CANCEL',
              style: TextStyle(
                fontSize: 14,
                fontFamily: fontFamilyHelvetica,
                color: Colors.black,
              ),
            ))),
        const SizedBox(
          width: 20,
        ),
        Expanded(child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: isDarkTheme ? Colors.white :  const Color(0xffd4d4d4),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5))
            ),
            onPressed: onSaveTap,
            child: const Text(
              'SAVE',
              style: TextStyle(
                  fontSize: 14,
                  fontFamily: fontFamilyHelvetica,
                  color: Colors.black),
            ))),
      ],
    );
  }
}