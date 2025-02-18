import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';
import 'package:quest_health_ledger/src/widgets/title_row_widget.dart';

import '../../bloc_cubit/fasting_ledger_tab_change/fasting_ledger_tab_change_bloc.dart';
import '../../providers/theme_service_provider.dart';
import 'fasting_graph/fasting_graph_page.dart';
import 'fasting_ledger/fasting_ledger_page.dart';
import 'fasting_timer_page/timer_main_page.dart';

class FastingHomePage extends StatelessWidget{
  const FastingHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color primaryBgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
      child: Column(
        children: [
          const TitleRowWidget(title: 'QUEST*', pageTitle: "FASTING LEDGER"),
          const SizedBox(height: 10,),
          BlocBuilder<FastingLedgerTabChangeBloc, FastingLedgerTabChangeState>(
              builder: (_, state) {
                return Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: primaryBgColor
                  ),
                  child: IntrinsicHeight(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: _buildTabWidget(
                                    selectedTabIndex: state.tabIndex,
                                    tabIndex: 0,
                                    title: "Timer",
                                    isDarkTheme: isDarkTheme,
                                    onTap: ()=> context.read<FastingLedgerTabChangeBloc>().add(TabChangeEvent(tabIndex: 0))
                                ),
                              ),
                              if(state.tabIndex == 2)
                                SvgPicture.asset(AppIcons.icVerticalDivider, height: 35,),
                            ],
                          ),
                        ),

                        Expanded(
                            child: _buildTabWidget(
                                selectedTabIndex: state.tabIndex,
                                tabIndex: 1,
                                title: "Ledger",
                                isDarkTheme: isDarkTheme,
                                onTap: ()=> context.read<FastingLedgerTabChangeBloc>().add(TabChangeEvent(tabIndex: 1))
                            )),

                        Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if(state.tabIndex == 0)
                                  SvgPicture.asset(AppIcons.icVerticalDivider, height: 35,),
                                Expanded(
                                  child: _buildTabWidget(
                                      selectedTabIndex: state.tabIndex,
                                      tabIndex: 2,
                                      title: "Graph",
                                      isDarkTheme: isDarkTheme,
                                      onTap: ()=> context.read<FastingLedgerTabChangeBloc>().add(TabChangeEvent(tabIndex: 2))
                                  ),
                                ),
                              ],
                            ))
                      ],
                    ),
                  ),
                );
              }
          ),
          const SizedBox(height: 10,),
          Expanded(
            child: BlocBuilder<FastingLedgerTabChangeBloc, FastingLedgerTabChangeState>(
              builder: (_, state) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 600),
                  transitionBuilder: (child, animation) {
                    return AnimatedBuilder(
                      animation: animation,
                      child: child,
                      builder: (context, child) {
                        double value = animation.value;
                        return Transform(
                          transform: Matrix4.rotationY(value * 3.14159), // Rotate on Y-axis
                          alignment: Alignment.center,
                          child: value > 0.5
                              ? Transform(
                            transform: Matrix4.rotationY(3.14159),
                            alignment: Alignment.center,
                            child: child,
                          )
                              : child,
                        );
                      },
                    );
                  },
                  child: _buildPage(state.tabIndex),
                );
              },
            ),
          ),

        ],
      ),
    );
  }

  // Method to Build Pages Based on Tab Index
  Widget _buildPage(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return const TimerMainPage(key: ValueKey(0));
      case 1:
        return const FastingLedgerPage(key: ValueKey(1));
      case 2:
        return const FastingGraphPage(key: ValueKey(2));
      default:
        return const TimerMainPage(key: ValueKey(0));
    }
  }

  Widget _buildTabWidget(
      {required int selectedTabIndex,
        required int tabIndex,
        required String title,
        required VoidCallback onTap,
        required bool isDarkTheme
      }) {
    bool isSelected = tabIndex == selectedTabIndex;
    Color textColor = isDarkTheme && isSelected ? Colors.black : isDarkTheme ? Colors.white : Colors.black;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        margin: const EdgeInsets.all(5),
        decoration: isSelected ? BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: isSelected ? Colors.white : Colors.black
        ) : null,
        child:  Text(
          title,
          textAlign: TextAlign.center,
          style:  TextStyle(fontSize: 16, color: textColor),
        ),
      ),
    );
  }

}