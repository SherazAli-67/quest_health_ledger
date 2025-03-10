import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/features/settings/animated_why_so_serious_page.dart';
import 'package:quest_health_ledger/src/features/settings/settings_item_widget.dart';
import 'package:quest_health_ledger/src/features/settings/widgets/about_quest_widget.dart';
import 'package:quest_health_ledger/src/features/settings/widgets/export_data_widget.dart';
import 'package:quest_health_ledger/src/features/settings/widgets/privacy_policy_page.dart';
import 'package:quest_health_ledger/src/features/settings/widgets/terms_of_service_page.dart';
import 'package:quest_health_ledger/src/features/settings/widgets/themes_page.dart';
import 'package:quest_health_ledger/src/features/settings/widgets/units_of_measurement_page.dart';
import 'package:quest_health_ledger/src/helpers/url_launcher_helper.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/widgets/title_row_widget.dart';

class QuestSettingsPage extends StatefulWidget{
  const QuestSettingsPage({super.key});

  @override
  State<QuestSettingsPage> createState() => _QuestSettingsPageState();
}

class _QuestSettingsPageState extends State<QuestSettingsPage> {


  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;

    return Scaffold(
      backgroundColor: isDarkTheme ? Colors.black : Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 10.0, right: 10, top: 10),
          child: Column(
            children: [
              const TitleRowWidget(pageTitle: "SETTNGS", title: 'QUEST*',),
              const SizedBox(height: 20,),
              Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SettingsItemWidget(title: "Rate on App Store", expandedWidget: const SizedBox(), isExpandable: false, isDarkTheme: isDarkTheme,onTap: _onRateUsClick,),
                        const SizedBox(height: 15,),
                        SettingsItemWidget(title: "About QUEST* Health Ledger", expandedWidget: const AboutQuestWidget(), isDarkTheme: isDarkTheme,),
                        const SizedBox(height: 15,),
                        SettingsItemWidget(title: "Units of Measurement", expandedWidget: const UnitsOfMeasurementPage(), isDarkTheme: isDarkTheme,),
                        const SizedBox(height: 15,),
                        SettingsItemWidget(title: "Themes", expandedWidget: const SettingsThemesDropdownPage(), isDarkTheme: isDarkTheme,),
                        const SizedBox(height: 15,),
                        SettingsItemWidget(title: "Export Data", expandedWidget: const ExportDataWidget(), isDarkTheme: isDarkTheme,),
                        const SizedBox(height: 15,),
                        SettingsItemWidget(title: "Terms of Service", expandedWidget: const TermsOfServicePage(), isDarkTheme: isDarkTheme,),
                        const SizedBox(height: 15,),
                        SettingsItemWidget(title: "Privacy Policy", expandedWidget: const PrivacyPolicyDescription(), isDarkTheme: isDarkTheme,),
                        const SizedBox(height: 15,),
                        SettingsItemWidget(title: "ACME X LLC • QUEST*", expandedWidget: const SizedBox(), isExpandable: false, isDarkTheme: isDarkTheme, onTap: _onAcmeXLLCQuestTap,),
                      ],
                    ),
                  )),
              AppBar(
                  backgroundColor: isDarkTheme ? Colors.black : Colors.white,
                  elevation: 0,
                  leading: GestureDetector(
                      onTap: (){
                        Navigator.of(context).pop();
                      },
                      child: Image.asset(AppIcons.icNonActiveSettings, color: isDarkTheme ? Colors.white : Colors.black,)),
                  leadingWidth: 25,
                  title: TextButton(onPressed: (){
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        transitionDuration: const Duration(milliseconds: 500),
                        reverseTransitionDuration: const Duration(milliseconds: 500),
                        pageBuilder: (context, animation, secondaryAnimation) => FadeTransition(
                          opacity: animation,
                          child: const AnimatedWhySoSeriousPage(),
                        ),
                      ),
                    );
                     /* PageOpenHelper.openPageFromBottom(
                          context: context,
                          child: const AnimatedTextScreen(),);*/
                  }, child: Text("ACME X LLC", style: TextStyle(fontSize: 11, color: isDarkTheme ? Colors.white : Colors.black),),)
              )
            ],
          ),
        ),
      ),
    );
  }

  void _onRateUsClick()async{
   await UrlLauncherHelper.launchAppUrl(url: appStoreUrl);
  }

  void _onAcmeXLLCQuestTap()async{
    await UrlLauncherHelper.launchAppUrl(url: acmeXLlcQuestUrl);
  }
}
