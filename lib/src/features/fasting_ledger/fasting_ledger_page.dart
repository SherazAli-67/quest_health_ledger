import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quest_health_ledger/src/bloc_cubit/main_menu_bloc/main_menu_bloc.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/widgets/graph_page.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/widgets/ledger_page.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/widgets/timer_page.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';

class FastingLedgerPage extends StatelessWidget{
  const FastingLedgerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColorBlack,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
          child: Column(
            children: [
               const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("QUEST*", style: AppTextStyles.headingTextStyle),
                  Text("FASTING LEDGER", style: TextStyle(fontSize: 24),)
                ],
              ),
              const SizedBox(height: 10,),
              Expanded(
                child: BlocBuilder<MainMenuTabChangeBloc, MainMenuState>(
                  builder: (_, state) {
                    return _buildPage(state.tabIndex);
                    /*return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      transitionBuilder: (child, animation) {
                        const rotationStart = -1.0;
                        const rotationEnd = 0.0;

                        var rotateTween = Tween<double>(begin: rotationStart, end: rotationEnd)
                            .chain(CurveTween(curve: Curves.easeInOut));

                        return RotationTransition(
                          turns: animation.drive(rotateTween),
                          child: child,
                        );
                      },
                      child: _buildPage(state.tabIndex),
                    );*/
                  },
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  // Method to Build Pages Based on Tab Index
  Widget _buildPage(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return const TimerPage(key: ValueKey(0));
      case 1:
        return const LedgerPage(key: ValueKey(1));
      case 2:
        return const GraphPage(key: ValueKey(2));
      default:
        return const TimerPage(key: ValueKey(0));
    }
  }
}