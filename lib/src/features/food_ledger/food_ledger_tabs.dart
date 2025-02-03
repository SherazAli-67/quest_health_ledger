import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quest_health_ledger/src/features/food_ledger/widgets/food_ledger_list_page.dart';

import '../../bloc_cubit/food_ledger_tab_change/food_ledger_tab_change_bloc.dart';
import '../../res/app_colors.dart';

class FoodLedgerTabs extends StatefulWidget {
  const FoodLedgerTabs({super.key});

  @override
  FoodLedgerTabsState createState() => FoodLedgerTabsState();
}

class FoodLedgerTabsState extends State<FoodLedgerTabs> with SingleTickerProviderStateMixin{
  late TabController _tabController;

  final List<String> _defaultTabs = ["Ledger", "Graph"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _defaultTabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<FoodLedgerTabChangeBloc, FoodLedgerTabChangeState>(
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
                                  title: "Ledger",
                                  onTap: ()=> context.read<FoodLedgerTabChangeBloc>().add(TabChangeEvent(tabIndex: 0))
                              ),
                            ),
                            /*if(state.tabIndex == 2)
                              SvgPicture.asset(AppIcons.icVerticalDivider, height: 35,),*/
                          ],
                        ),
                      ),

                      Expanded(
                          child: _buildTabWidget(
                              selectedTabIndex: state.tabIndex,
                              tabIndex: 1,
                              title: "Graph",
                              onTap: ()=> context.read<FoodLedgerTabChangeBloc>().add(TabChangeEvent(tabIndex: 1))
                          )),

                    ],
                  ),
                ),
              );
            }
        ),
        const SizedBox(height: 10,),
        Expanded(
          child: BlocBuilder<FoodLedgerTabChangeBloc, FoodLedgerTabChangeState>(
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
    );
  }

  // Method to Build Pages Based on Tab Index
  Widget _buildPage(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return const FoodLedgerListPage(key: ValueKey(0));
      case 1:
        return const SizedBox();
      case 2:
        return const SizedBox();
      default:
        return const SizedBox();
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
        padding: const EdgeInsets.all(4),
        margin: const EdgeInsets.all(5),
        decoration: isSelected ? _buildSelectedBoxDecoration() : null,
        child:  Text(
          title,
          textAlign: TextAlign.center,
          style:  TextStyle(fontSize: 16, color: isSelected ? Colors.black : Colors.white),
        ),
      ),
    );
  }

  BoxDecoration _buildSelectedBoxDecoration() {
    return BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white
    );
  }
}
