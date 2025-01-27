import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/bloc_cubit/main_menu_bloc/main_menu_bloc.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger_page.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/theme/app_theme.dart';

void main() {
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider<FastingProvider>(
          create: (_) => FastingProvider(),
        ),
      ],
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_)=> MainMenuTabChangeBloc())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: appTitle,
        theme: AppTheme.darkTheme,
        home: const FastingLedgerPage()
      ),
    );
  }
}

