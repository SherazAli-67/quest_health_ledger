import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';

import '../../res/app_strings.dart';

class AnimatedTextScreen extends StatefulWidget {
  const AnimatedTextScreen({super.key, required this.onTap});
  final VoidCallback onTap;
  @override
  AnimatedTextScreenState createState() => AnimatedTextScreenState();
}

class AnimatedTextScreenState extends State<AnimatedTextScreen> {
  bool _isVisible = false;

  void _toggleAnimation() {
    setState(()=> _isVisible = !_isVisible);
    if(!_isVisible){
      Navigator.of(context).pop();

    }
  }
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      setState(()=> _isVisible = !_isVisible);

    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Size size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final screenHeight = size.height;
    return Scaffold(
      backgroundColor: isDarkTheme ? Colors.black87 : Colors.grey.withOpacity(0.5),
       body: Stack(
        children: [
          // Background Image sliding from bottom to top
          AnimatedPositioned(
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeInOut,
            bottom: _isVisible ? 0 : -screenHeight, // Moves up when visible
            left: 0,
            right: 0,
            child: Stack(
              children: [
                Image.asset(
                    AppIcons.icSnake, // Change to your image
                    fit: BoxFit.cover,
                    height: screenHeight,
                ),
                Container(
                  height: screenHeight,
                  width: screenWidth,
                  color: isDarkTheme ? Colors.black87 : Colors.grey.withOpacity(0.87)
                )
              ],
            ),
          ),

          // Tap to trigger animation
          Align(
            alignment: Alignment.bottomCenter,
            child: GestureDetector(
              onTap: _toggleAnimation,
              child: const Padding(
                padding: EdgeInsets.only(bottom: 40),
                child: Text(
                  "ACME X LLC",
                  style: TextStyle(
                      fontSize: 11,
                      color: Colors.white
                  ),
                ),
              ),
            ),
          ),
      
          // Animated words
          AnimatedPositioned(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            top: screenHeight * 0.4, // Same height for "Why" and "So"
            left: _isVisible ? screenWidth * 0.2 : -100, // Comes from left
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: _isVisible ? 1.0 : 0.0,
              child: Text(
                "Why",
                style: _textStyle(),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            top: screenHeight * 0.4, // Same height for "Why" and "So"
            right: _isVisible ? screenWidth * 0.25 : -100, // Comes from right
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: _isVisible ? 1.0 : 0.0,
              child: Text(
                "so",
                style: _textStyle(),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeInOut,
            top: screenHeight * 0.5, // Below "Why so"
            left: _isVisible ? screenWidth * 0.18 : -100, // Comes from left
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 700),
              opacity: _isVisible ? 1.0 : 0.0,
              child: Text(
                "Serious?!",
                style: _textStyle(),
              ),
            ),
          ),
        ],
      ),
    );
   /* return Scaffold(
      backgroundColor:  Colors.black,
      body: ,
    );*/
  }

  TextStyle _textStyle() {
    return const TextStyle(
      fontSize: 100,
      fontWeight: FontWeight.bold,
      color: Colors.white,
      fontFamily: fontFamilyNanumBrushScript
    );
  }
}