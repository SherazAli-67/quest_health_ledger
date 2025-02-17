import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/features/settings/settings_item_widget.dart';
import 'package:quest_health_ledger/src/features/settings/widgets/about_quest_widget.dart';
import 'package:quest_health_ledger/src/features/settings/widgets/export_data_widget.dart';
import 'package:quest_health_ledger/src/features/settings/widgets/privacy_policy_page.dart';
import 'package:quest_health_ledger/src/features/settings/widgets/terms_of_service_page.dart';
import 'package:quest_health_ledger/src/features/settings/widgets/units_of_measurement_page.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';
import 'package:quest_health_ledger/src/widgets/title_row_widget.dart';

class QuestSettingsPage extends StatelessWidget{
  const QuestSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 10.0, right: 10, top: 10),
          child: Column(
            children: [
              const TitleRowWidget(pageTitle: "SETTNGS", title: 'QUEST*',),
              const SizedBox(height: 20,),
              const Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SettingsItemWidget(title: "Rate on App Store", expandedWidget: AboutQuestWidget(), isExpandable: false,),
                        SizedBox(height: 15,),
                        SettingsItemWidget(title: "About QUEST* Health Ledger", expandedWidget: AboutQuestWidget()),
                        SizedBox(height: 15,),
                        SettingsItemWidget(title: "Units of Measurement", expandedWidget: UnitsOfMeasurementPage()),
                        SizedBox(height: 15,),
                        SettingsItemWidget(title: "Export Data", expandedWidget: ExportDataWidget()),
                        SizedBox(height: 15,),
                        SettingsItemWidget(title: "Terms of Service", expandedWidget: TermsOfServicePage()),
                        SizedBox(height: 15,),
                        SettingsItemWidget(title: "Privacy Policy", expandedWidget: PrivacyPolicyDescription()),
                        SizedBox(height: 15,),
                        SettingsItemWidget(title: "ACME X LLC • QUEST*", expandedWidget: PrivacyPolicyDescription(), isExpandable: false,),

                      ],
                    ),
                  )),
              AppBar(
                leading: GestureDetector(
                    onTap: (){
                      Navigator.of(context).pop();
                    },
                    child: Image.asset(AppIcons.icSettings, color: Colors.white,)),
                leadingWidth: 25,
                title: const Text("ACME X LLC", style: TextStyle(fontSize: 11, color: Colors.white),),
              )
            ],
          ),
        ),
      ),
    );
  }
}