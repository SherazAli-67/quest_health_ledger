import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:quest_health_ledger/src/widgets/quest_custom_tab_widget.dart';

import '../../../bloc_cubit/food_ledger_tab_change/food_ledger_tab_change_bloc.dart';
import '../../../res/app_colors.dart';
import '../../../res/app_icons.dart';


class FoodGraphTab extends StatelessWidget{
  const FoodGraphTab({super.key, required this.toggleView});
  final VoidCallback toggleView;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 50,
          child: BlocBuilder<FoodLedgerTabChangeBloc, FoodLedgerTabChangeState>(
              builder: (_, state) {
                return IntrinsicHeight(
                  child: Row(

                    children: [
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.primaryBgColor),
                        padding: const EdgeInsets.only(right: 5),
                        child: Row(
                          children: [

                            QuestCustomTabWidget(
                                selectedTabIndex: state.tabIndex,
                                tabIndex: 0,
                                title: "Ledger",
                                onTap: (){
                                  context
                                      .read<FoodLedgerTabChangeBloc>()
                                      .add(TabChangeEvent(tabIndex: 0));
                                  toggleView();
                                }),
                            QuestCustomTabWidget(
                                selectedTabIndex: state.tabIndex,
                                tabIndex: 1,
                                title: "Graph",
                                isExpandedView: true,
                                onTap: () {
                                  context
                                      .read<FoodLedgerTabChangeBloc>()
                                      .add(TabChangeEvent(tabIndex: 1));
                                })
                          ],
                        ),
                      ),
                      const SizedBox(width: 10,),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.primaryBgColor),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 75,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: QuestCustomTabWidget(
                                            selectedTabIndex: state.tabIndex,
                                            tabIndex: 2,
                                            title: "All",
                                            onTap: () {
                                              context
                                                  .read<FoodLedgerTabChangeBloc>()
                                                  .add(TabChangeEvent(tabIndex: 2));
                                            }),
                                      ),
                                      if(state.tabIndex == 4 || state.tabIndex == 5)
                                        SvgPicture.asset(AppIcons.icVerticalDivider, height: 30,),
                                    ],
                                  ),
                                ),

                                SizedBox(
                                  width: 75,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: QuestCustomTabWidget(
                                            selectedTabIndex: state.tabIndex,
                                            tabIndex: 3,
                                            title: "Year",
                                            onTap: () {
                                              context
                                                  .read<FoodLedgerTabChangeBloc>()
                                                  .add(TabChangeEvent(tabIndex: 3));
                                            }),
                                      ),
                                      if(state.tabIndex == 2 || state.tabIndex == 5)
                                        SvgPicture.asset(AppIcons.icVerticalDivider, height: 30,),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 75,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: QuestCustomTabWidget(
                                            selectedTabIndex: state.tabIndex,
                                            tabIndex: 4,
                                            title: "Month",
                                            onTap: () {
                                              context
                                                  .read<FoodLedgerTabChangeBloc>()
                                                  .add(TabChangeEvent(tabIndex: 4));
                                            }),
                                      ),
                                      if(state.tabIndex == 2 || state.tabIndex == 3)
                                        SvgPicture.asset(AppIcons.icVerticalDivider, height: 30,),
                                    ],
                                  ),
                                ),
                                QuestCustomTabWidget(
                                    selectedTabIndex: state.tabIndex,
                                    tabIndex: 5,
                                    title: "Week",
                                    onTap: () {
                                      context
                                          .read<FoodLedgerTabChangeBloc>()
                                          .add(TabChangeEvent(tabIndex: 5));
                                    })
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
        ),
      ],
    );
  }
}