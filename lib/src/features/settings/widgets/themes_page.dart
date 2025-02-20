import 'package:flutter/material.dart';
import 'package:flutter_dynamic_icon_plus/flutter_dynamic_icon_plus.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/theme/app_theme.dart';

class SettingsThemesDropdownPage extends StatefulWidget{
  const SettingsThemesDropdownPage({super.key});

  @override
  State<SettingsThemesDropdownPage> createState() => _SettingsThemesDropdownPageState();
}

class _SettingsThemesDropdownPageState extends State<SettingsThemesDropdownPage> {

  final List<Map<String, dynamic>> _appIcons = [
    {
      'icon' : AppIcons.icWhiteRedThemeIcon,
      'title' : 'white_on_red'
    },
    {
      'icon' : AppIcons.icRedWhiteThemeIcon,
      'title' : 'red_on_white'
    },
    {
      'icon' :  AppIcons.icWhiteBlackThemeIcon,
      'title' : 'white_on_black'
    },
    {
      'icon' : AppIcons.icBlackWhiteThemeIcon,
      'title' : 'black_on_white'
    },
  ];
  
  final List<Color> _baseColors = [
    const Color(0xff000000),
    const Color(0xff282D36),
    const Color(0xffFFFFFF),
    const Color(0xff333737),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeServiceProvider>(builder: (ctx, themeServiceProvider, _){
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.0, vertical: 2),
            child: Text("Icons", style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica),),
          ),
          Wrap(
            children: List.generate(_appIcons.length, (index){
              String icon = _appIcons[index]['icon'];
              bool isSelected = themeServiceProvider.selectedIcon == icon;
              return GestureDetector(
                onTap: () async {
                  themeServiceProvider.setAppIcon(icon);
                 /* try {
                    if (await FlutterDynamicIcon.supportsAlternateIcons) {
                      await FlutterDynamicIcon.setAlternateIconName('white_on_black');
                      debugPrint("App icon change successful");
                      return;
                    }
                  } catch (e) {
                    debugPrint("Failed to change app icon: ${e.toString()}");
                  }*/

                  try {
                    if (await FlutterDynamicIconPlus.supportsAlternateIcons) {
                      await FlutterDynamicIconPlus.setAlternateIconName(
                        iconName: _appIcons[index]['title'],
                        blacklistBrands: ['Redmi'],
                        blacklistManufactures: ['Xiaomi'],
                        blacklistModels: ['Redmi 200A'],
                      );
                      return;
                    }
                  } catch (e) {
                    debugPrint("Failed to change app icon: ${e.toString()}");
                  }

                },
                child: Container(
                  padding: const EdgeInsets.all(2),
                  margin: EdgeInsets.only(left: index == 0 ? 5 : 0, right: 15),
                  decoration: BoxDecoration(
                      borderRadius: isSelected ? BorderRadius.circular(15) : BorderRadius.circular(15),
                      border: isSelected ? Border.all(color: Colors.white, width: 2) : null
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(icon, width: 70, height: 70,),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 10,),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0, ),
            child: Text("Base", style: TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica),),
          ),
          const SizedBox(height: 5,),
          GestureDetector(
            onTap: (){
              themeServiceProvider.setAppTheme(theme: AppTheme.darkTheme);
            },
            child:  _buildColorItem(color: _baseColors[0], index: 0, isSelected: themeServiceProvider.isDarkTheme),

           /* Row(
              children: [
                _buildColorItem(color: _baseColors[0], index: 0, isSelected: themeServiceProvider.isDarkTheme),
                _buildColorItem(color: _baseColors[3], index: 3, isSelected: themeServiceProvider.isDarkTheme),
              ],
            ),*/
          ),
          const SizedBox(height: 20,),
          GestureDetector(
            onTap: (){
              themeServiceProvider.setAppTheme(theme: AppTheme.lightTheme);
            },
            child: _buildColorItem(color: _baseColors[2], index: 3, isSelected: !themeServiceProvider.isDarkTheme),

            /*Row(
              children: [
                _buildColorItem(color: _baseColors[2], index: 3, isSelected: !themeServiceProvider.isDarkTheme),
                _buildColorItem(color: _baseColors[3], index: 1, isSelected: !themeServiceProvider.isDarkTheme),
              ],
            ),*/
          ),
          const SizedBox(height: 10,),
        ],
      );
    });

  }

  Widget _buildColorItem({required Color color, required int index, required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.all(2),
      margin: EdgeInsets.only(left: index == 0 || index == 3 ? 5 : 0, right: 20),
      height: index == 3 ? 65 : 70,
      width: index == 3 ? 65 : 70,
      decoration: BoxDecoration(
          color: color, borderRadius: BorderRadius.circular(15),
        border: isSelected ? Border.all(color: Colors.white) : null
      ),
    );
  }
}