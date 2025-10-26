import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/bloc_cubit/food_ledger_tab_change/food_ledger_tab_change_bloc.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/theme/app_theme.dart';
import 'src/bloc_cubit/fasting_ledger_tab_change/fasting_ledger_tab_change_bloc.dart';
import 'src/features/main_menu_page.dart';

void main() {
  // SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider<FastingProvider>(
          create: (_) => FastingProvider(),
        ),
        ChangeNotifierProvider<FoodsProvider>(
          create: (_) => FoodsProvider(),
        ),
        ChangeNotifierProvider<WeightProvider>(
          create: (_) => WeightProvider(),
        ),
        ChangeNotifierProvider<ThemeServiceProvider>(
          create: (_) => ThemeServiceProvider(),
        ),
      ],
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_)=> FastingLedgerTabChangeBloc()),
        BlocProvider(create: (_)=> FoodLedgerTabChangeBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // debugShowMaterialGrid: true,
        title: appTitle,
        theme: isDarkTheme ? AppTheme.darkTheme : AppTheme.lightTheme,
        home:

        const MainMenuPage()
      ),
    );
  }
}

