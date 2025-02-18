import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';
import 'package:quest_health_ledger/src/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeServiceProvider extends ChangeNotifier {
  final String _selectedIconKey = 'selectedAppIcon';
  final String _isDarkThemeKey = 'isDarkTheme';

  bool _isDarkTheme = true;
  String _selectedIcon = '';
  String get selectedIcon => _selectedIcon;
  bool get isDarkTheme => _isDarkTheme;

  ThemeServiceProvider(){
    _initAppSettings();
  }

  void _initAppSettings() async{
    final prefs = await  SharedPreferences.getInstance();
    _selectedIcon = prefs.getString(_selectedIconKey) ?? AppIcons.icWhiteRedThemeIcon;
    _isDarkTheme = prefs.getBool(_isDarkThemeKey) ?? true;
    notifyListeners();
  }

  void setAppIcon(String icon)async{
    _selectedIcon = icon;
    notifyListeners();
    final prefs = await  SharedPreferences.getInstance();
    prefs.setString(_selectedIconKey, icon);
  }

  void setAppTheme({required ThemeData theme})async{
    final prefs = await  SharedPreferences.getInstance();
    if(theme == AppTheme.darkTheme){
      _isDarkTheme = true;
    }else{
      _isDarkTheme = false;
    }
    notifyListeners();

    await prefs.setBool(_isDarkThemeKey, _isDarkTheme);
  }
}
