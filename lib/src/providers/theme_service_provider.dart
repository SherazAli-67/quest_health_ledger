import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';
import 'package:quest_health_ledger/src/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeServiceProvider extends ChangeNotifier {
  final String _selectedIconKey = 'selectedAppIcon';
  final String _isDarkThemeKey = 'isDarkTheme';
  final String _personalityColorKey = 'personalityColor';

  Color _personalityColorHex = const Color(0xff64d3ff);
  bool _isDarkTheme =  true;
  String _selectedIcon = '';

  String get selectedIcon => _selectedIcon;
  bool get isDarkTheme => _isDarkTheme;
  Color get personalityColorHex => _personalityColorHex;

  ThemeServiceProvider(){
    _initAppSettings();
  }

  void _initAppSettings() async{
    final prefs = await  SharedPreferences.getInstance();
    _selectedIcon = prefs.getString(_selectedIconKey) ?? AppIcons.icWhiteRedThemeIcon;
    _isDarkTheme = prefs.getBool(_isDarkThemeKey) ?? true;
    _personalityColorHex = Color(prefs.getInt(_personalityColorKey) ?? 0xff64d3ff);
    notifyListeners();
  }

  void setAppIcon(String icon)async{
    _selectedIcon = icon;
    notifyListeners();
    final prefs = await  SharedPreferences.getInstance();
    prefs.setString(_selectedIconKey, icon);
  }

  void setAppTheme({required ThemeData theme})async{
    if(theme == AppTheme.darkTheme){
      _isDarkTheme = true;
    }else{
      _isDarkTheme = false;
    }
    notifyListeners();
    try{
      // const SharedPreferencesOptions sharedPreferencesOptions = SharedPreferencesOptions();
      final prefs = await  SharedPreferences.getInstance();
      /*await migrateLegacySharedPreferencesToSharedPreferencesAsyncIfNecessary(
        legacySharedPreferencesInstance: prefs,
        sharedPreferencesAsyncOptions: sharedPreferencesOptions,
        migrationCompletedKey: 'migrationCompleted',
      );*/
      await prefs.setBool(_isDarkThemeKey, _isDarkTheme);
    }catch(e){
      String errorMessage = e.toString();
      if(e is PlatformException){
        errorMessage = e.message!;
      }
      debugPrint("Exception while toggling theme: $errorMessage");
    }

  }

  void setPersonalityHexColor({required Color color})async{
    _personalityColorHex = color;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setInt(_personalityColorKey, color.value);
  }
}
