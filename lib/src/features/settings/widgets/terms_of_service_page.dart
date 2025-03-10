import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/res/app_descriptive_strings.dart';
class TermsOfServicePage extends StatelessWidget{
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
        padding: EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 40),
        child: Text(AppDescriptiveStrings.termsOfServiceDescription)
    );
  }
}