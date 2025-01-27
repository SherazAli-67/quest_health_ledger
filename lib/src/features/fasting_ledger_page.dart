import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quest_health_ledger/src/bloc_cubit/main_menu_bloc/main_menu_bloc.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/graph/graph_page.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/ledger_page/ledger_page.dart';
import 'package:quest_health_ledger/src/features/main_menu_page.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';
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
                  Text("FASTING LEDGER", style: TextStyle(fontSize: 24, color: Colors.white),)
                ],
              ),
              const SizedBox(height: 10,),
              BlocBuilder<MainMenuTabChangeBloc, MainMenuState>(
                  builder: (_, state) {
                    return Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.primaryBgColor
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
                                        onTap: ()=> context.read<MainMenuTabChangeBloc>().add(TabChangeEvent(tabIndex: 0))
                                    ),
                                  ),
                                  if(state.tabIndex == 2)
                                    SvgPicture.asset(AppIcons.icVerticalDivider, height: 45,),
                                ],
                              ),
                            ),

                            Expanded(
                                child: _buildTabWidget(
                                    selectedTabIndex: state.tabIndex,
                                    tabIndex: 1,
                                    title: "Ledger",
                                    onTap: ()=> context.read<MainMenuTabChangeBloc>().add(TabChangeEvent(tabIndex: 1))
                                )),

                            Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if(state.tabIndex == 0)
                                      SvgPicture.asset(
                                        AppIcons.icVerticalDivider,
                                        height: 45,
                                        colorFilter: const ColorFilter.mode(
                                            Colors.white, BlendMode.srcIn),
                                      ),
                                    Expanded(
                                      child: _buildTabWidget(
                                          selectedTabIndex: state.tabIndex,
                                          tabIndex: 2,
                                          title: "Graph",
                                          onTap: ()=> context.read<MainMenuTabChangeBloc>().add(TabChangeEvent(tabIndex: 2))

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
              const SizedBox(height: 20,),
              Expanded(
                child: BlocBuilder<MainMenuTabChangeBloc, MainMenuState>(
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
        ),
      ),
    );
  }

  // Method to Build Pages Based on Tab Index
  Widget _buildPage(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return const MainMenuPage(key: ValueKey(0));
      case 1:
        return const LedgerPage(key: ValueKey(1));
      case 2:
        return const GraphPage(key: ValueKey(2));
      default:
        return const MainMenuPage(key: ValueKey(0));
    }
  }

  Widget _buildTabWidget(
      {required int selectedTabIndex,
        required int tabIndex,
        required String title,
        required VoidCallback onTap,
      }) {
    bool isSelected = tabIndex == selectedTabIndex;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(5),
        margin: const EdgeInsets.all(5),
        decoration: isSelected ? _buildSelectedBoxDecoration() : null,
        child:  Text(
          title,
          textAlign: TextAlign.center,
          style:  TextStyle(fontSize: 18, color: isSelected ? Colors.black : Colors.white),
        ),
      ),
    );
  }

  BoxDecoration _buildSelectedBoxDecoration() {
    return BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white
    );
  }
}