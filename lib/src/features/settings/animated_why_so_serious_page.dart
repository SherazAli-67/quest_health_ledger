import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';

import '../../res/app_strings.dart';

class AnimatedWhySoSeriousPage extends StatefulWidget {
  const AnimatedWhySoSeriousPage({super.key,});
  @override
  AnimatedWhySoSeriousPageState createState() => AnimatedWhySoSeriousPageState();
}

class AnimatedWhySoSeriousPageState extends State<AnimatedWhySoSeriousPage> {
  bool _isVisible = false;

  void _toggleAnimation() {
    setState(() => _isVisible = !_isVisible);
    if (!_isVisible) {
      Navigator.of(context).pop();
    }
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() => _isVisible = true);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color bgColor = isDarkTheme ? Colors.black87 : Colors.white;
    Color textIconColor = isDarkTheme ?  Colors.white : const Color(0xff444444);
    TextStyle textStyle =  TextStyle(
        fontSize: 100,
        fontWeight: FontWeight.bold,
        color: textIconColor,
        fontFamily: fontFamilyNanumBrushScript);
    Size size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final screenHeight = size.height;

    int duration = 500;
    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          // Snake Image Animation (Comes from Bottom and Shrinks)
          AnimatedPositioned(
            duration: Duration(milliseconds: duration),
            curve: Curves.easeInOut,
            bottom: _isVisible ? 0 : -screenHeight, // Moves up
            left: 0,
            right: 0,
            child: AnimatedContainer(
              duration: Duration(milliseconds: duration),
              curve: Curves.easeInOut,
              height: _isVisible ? screenHeight : screenHeight * 1.2, // Shrinks in size
              child: isDarkTheme
                  ? Image.asset(AppIcons.icSnake)
                  : Image.asset(AppIcons.icSnake, color: Colors.grey.shade300,),


              /* isDarkTheme
                  ? Stack(
                children: [

                  Image.asset(
                    AppIcons.icSnake,
                    fit: BoxFit.cover,
                    height: screenHeight,
                  ),
                  Container(
                    height: screenHeight,
                    width: screenWidth,
                    color: bgColor
                  )
                ],
              )
                  : Opacity(opacity: isDarkTheme ? 0.3 : 0.8, child: Image.asset(
                isDarkTheme ? AppIcons.icSnake : AppIcons.icSnackWhiteTheme,
                fit: BoxFit.cover,
                height: screenHeight,
              ),),*/
            ),
          ),

          // Tap to trigger animation
          Align(
            alignment: Alignment.bottomCenter,
            child: GestureDetector(
              onTap: _toggleAnimation,
              child:  Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: Text(
                  "ACME X LLC",
                  style: TextStyle(fontSize: 11, color: textIconColor),
                ),
              ),
            ),
          ),

          // "Why" enters from the top
          // "Why" enters from the top


          AnimatedPositioned(
            duration:Duration(milliseconds: duration),
            curve: Curves.easeInOut,
            top: _isVisible ? screenHeight * 0.35 : -100, // Comes from top
            left: screenWidth * 0.2,
            child: AnimatedOpacity(
              duration: Duration(milliseconds: duration),
              opacity: _isVisible ? 1.0 : 0.0,
              child: Text(
                "Why",
                style: textStyle,
              ),
            ),
          ),
          // "So" enters from the right
          AnimatedPositioned(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            top: screenHeight * 0.35 , // Comes from top
            right: _isVisible ? screenWidth * 0.2 : -100, // Comes from right
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 400),
              opacity: _isVisible ? 1.0 : 0.0,
              child: Text(
                "So",
                style: textStyle
              ),
            ),
          ),

          // "Serious?!" enters from the left
          AnimatedPositioned(
            duration: Duration(milliseconds: duration),
            curve: Curves.easeInOut,
            top: screenHeight * 0.45,
            left: _isVisible ? screenWidth * 0.18 : -100, // Comes from left
            child: AnimatedOpacity(
              duration: Duration(milliseconds: duration),
              opacity: _isVisible ? 1.0 : 0.0,
              child: Text(
                "Serious?!",
                style: textStyle,
              ),
            ),
          ),

          // "Smile" (~) enters from the left
          AnimatedPositioned(
            duration: Duration(milliseconds: duration),
            curve: Curves.easeInOut,
            bottom: screenHeight * 0.2,
            left: _isVisible ? screenWidth * 0.38 : -100, // Comes from left
            child: AnimatedOpacity(
              duration: Duration(milliseconds: duration),
              opacity: _isVisible ? 1.0 : 0.0,
              child: Text(
                "~",
                style: TextStyle(fontSize: 200, fontFamily: fontFamilyNanumBrushScript, color:  isDarkTheme ? Colors.white : const Color(0xff444444)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<bool> delayDuration()async{
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}