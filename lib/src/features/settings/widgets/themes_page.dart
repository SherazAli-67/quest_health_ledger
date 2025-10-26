import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/theme/app_theme.dart';

class SettingsThemesDropdownPage extends StatefulWidget{
  const SettingsThemesDropdownPage({super.key});

  @override
  State<SettingsThemesDropdownPage> createState() => _SettingsThemesDropdownPageState();
}

class _SettingsThemesDropdownPageState extends State<SettingsThemesDropdownPage> {

  String currentIconName = "?";
  final MethodChannel platformChannel = const MethodChannel('com.example.change_icon/change_icon');

  final List<String> icons = [
    'AppIconWhiteRed',
    'AppIconRedWhite',
    'AppIconWhiteBlack',
    'AppIconBlackWhite',
  ];
  
  final List<Color> _baseColors = [
    const Color(0xff000000),
    const Color(0xffFFFFFF),
  ];

  final List<Color> _personalityColor = [
    const Color(0xffA6FE00),
    const Color(0xff64D2FF),
    const Color(0xffFA1959),
    const Color(0xffF40022),
    const Color(0xffF25514),
    const Color(0xff6947CB),
    const Color(0xffD3D307),
  ];


  @override
  void initState() {
    super.initState();
   /* FlutterDynamicIcon.getAlternateIconName().then((v) {
      setState(() {
        currentIconName = v ?? "`primary`";
      });
    });*/
  }
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Consumer<ThemeServiceProvider>(builder: (ctx, themeServiceProvider, _){

      Color textIconColor = themeServiceProvider.isDarkTheme ? Colors.white : Colors.black;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
            child: Text("Icons", style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor, fontWeight: FontWeight.w500),),
          ),
          Wrap(
            children: List.generate(icons.length, (index){
              String icon = icons[index];
              bool isSelected = themeServiceProvider.selectedIcon == icon;
              return GestureDetector(
                onTap: () async {
                  themeServiceProvider.setAppIcon(icon);
                  _changeIcon(icon);
                },
                child: Container(
                  padding: const EdgeInsets.all(2),
                  margin: const EdgeInsets.only(left: 10, right: 10),
                  decoration: BoxDecoration(
                      borderRadius: isSelected ? BorderRadius.circular(13) : BorderRadius.circular(15),
                      border: isSelected ? Border.all(color: Colors.white, width: 2) : null
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: Image.asset('assets/$icon.png', width: 65, height: 65,),
                  ),
                ),
              );
            }),
          ),
         const SizedBox(height: 10,),
           Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, ),
            child: Text("Base", style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          ),

          const SizedBox(height: 5,),
          GestureDetector(
            onTap: (){
              themeServiceProvider.setAppTheme(theme: AppTheme.darkTheme);
            },
            child:  _buildColorItem(color: _baseColors[0], index: 0, isSelected: themeServiceProvider.isDarkTheme),
          ),

          const SizedBox(height: 15,),
          GestureDetector(
            onTap: ()=> themeServiceProvider.setAppTheme(theme: AppTheme.lightTheme),
            child: _buildColorItem(color: _baseColors[1], index: 1, isSelected: !themeServiceProvider.isDarkTheme),
          ),

          const SizedBox(height: 10,),

          Padding(
            padding:const EdgeInsets.symmetric(horizontal: 15.0, ),
            child: Text("Personality", style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica, color: textIconColor),),
          ),

          Wrap(
            children: List.generate(_personalityColor.length, (index){
              Color icon = _personalityColor[index];
              bool isSelected = themeServiceProvider.personalityColorHex == icon;
              return GestureDetector(
                onTap: () async {
                  themeServiceProvider.setPersonalityHexColor(color: icon);
                },
                child: Container(
                  padding: const EdgeInsets.all(2),
                  margin: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
                  decoration: BoxDecoration(
                      borderRadius: isSelected ? BorderRadius.circular(13) : BorderRadius.circular(15),
                      border: isSelected ? Border.all(color: Colors.white, width: 1) : null
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: Container(
                      height: 65,
                      width: 65,
                      decoration: BoxDecoration(
                        color: icon,
                        borderRadius: BorderRadius.circular(13)
                      ),
                    )
                  ),
                ),
              );
            }),
          ),
          /*SizedBox(
            height: size.height*0.22,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _personalityColor.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4, childAspectRatio: 1/0.5),
                itemBuilder: (ctx, index) {
                  Color color =  index <= _personalityColor.length-1 ? _personalityColor[index] : _personalityColor[0];
              bool isSelected = themeServiceProvider.personalityColorHex.value == color.value;
              return GestureDetector(
                  onTap: () async {
                    themeServiceProvider.setPersonalityHexColor(color: color);
                  },
                  child: Padding(
                      padding: const EdgeInsets.all(0),
                      child:_buildColorItem(color: color, index: 0, isSelected: isSelected)

                  )
              );

            }),
          ),*/
          const SizedBox(height: 10,),
          _buildColorPicker(themeServiceProvider, size.height * 0.45, size.width * 0.91),
        ],
      );
    });

  }

  SizedBox _buildColorPicker(ThemeServiceProvider themeServiceProvider, height, width) {
    return SizedBox(
          height: height,
          child: Column(
            children: [
              ColorPicker(
                colorPickerWidth: width,
                pickerAreaHeightPercent: 0.8, // Adjust for better appearance
                paletteType: PaletteType.hsv, // Ensures the color bar is included
                pickerColor: themeServiceProvider.personalityColorHex,
                onColorChanged: (color) {
                  themeServiceProvider.setPersonalityHexColor(color: color);
                },
                pickerAreaBorderRadius: BorderRadius.circular(10),
                enableAlpha: false, // Removes opacity slider
                labelTypes: const [], // Removes RGB/HEX labels
                displayThumbColor: false, // Removes the circular color preview
              ),
            ],
          ),
        );
  }

  Widget _buildColorItem({required Color color, required int index, required bool isSelected}) {
    return Container(
      padding: index == 0 ? EdgeInsets.zero : const EdgeInsets.all(2),
      margin: const EdgeInsets.only(left: 10),
      height: 65,
      width: 65,
      decoration: BoxDecoration(
          color: color, borderRadius: BorderRadius.circular(13),
        border: isSelected ? Border.all(color: index == 0?  Colors.white : Colors.black, width: 2) : null
      ),
    );
  }

  Future<void> _changeIcon(String iconName) async {
    try {
      await platformChannel.invokeMethod('changeIcon', iconName);
    } on PlatformException catch (e) {
      debugPrint('Error changing icon: ${e.message}');
    }
  }
}