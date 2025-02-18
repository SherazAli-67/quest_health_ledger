import 'package:flutter/material.dart';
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

  final List<String> _appIcons = [
    AppIcons.icWhiteRedThemeIcon,
    AppIcons.icRedWhiteThemeIcon,
    AppIcons.icWhiteBlackThemeIcon,
    AppIcons.icBlackWhiteThemeIcon,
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
              String icon = _appIcons[index];
              bool isSelected = themeServiceProvider.selectedIcon == icon;
              return GestureDetector(
                onTap: ()=> themeServiceProvider.setAppIcon(icon),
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
            child: Row(
              children: [
                _buildColorItem(color: _baseColors[0], index: 0, isSelected: themeServiceProvider.isDarkTheme),
                _buildColorItem(color: _baseColors[1], index: 1, isSelected: themeServiceProvider.isDarkTheme),
              ],
            ),
          ),
          const SizedBox(height: 20,),
          GestureDetector(
            onTap: (){
              themeServiceProvider.setAppTheme(theme: AppTheme.lightTheme);
            },
            child: Row(
              children: [
                _buildColorItem(color: _baseColors[2], index: 3, isSelected: !themeServiceProvider.isDarkTheme),
                _buildColorItem(color: _baseColors[3], index: 1, isSelected: !themeServiceProvider.isDarkTheme),
              ],
            ),
          ),
          const SizedBox(height: 10,),
          /*Row(
            children: [
              Expanded(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: _buildColorItem(color: _baseColors[0])),
                          Expanded(child:  _buildColorItem(color: _baseColors[1])),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _buildColorItem(color: _baseColors[2])),
                          Expanded(child:  _buildColorItem(color: _baseColors[3])),
                        ],
                      ),
                    ],
                  )
              ),
              const Expanded(child: SizedBox()),
            ],
          )*/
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