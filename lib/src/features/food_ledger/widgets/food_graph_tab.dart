import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/widgets/quest_custom_tab_widget.dart';

import '../../../bloc_cubit/food_ledger_tab_change/food_ledger_tab_change_bloc.dart';
import '../../../providers/theme_service_provider.dart';
import '../../../res/app_colors.dart';
import '../../../res/app_icons.dart';


class GraphTab extends StatelessWidget{
  const GraphTab({super.key, required this.toggleView});
  final VoidCallback toggleView;

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    return Container(
      padding: const EdgeInsets.only(left: 5.0, top: 0, bottom: 0),
      child: Column(
        children: [
          SizedBox(
            height: 55,
            child: BlocBuilder<FoodLedgerTabChangeBloc, FoodLedgerTabChangeState>(
                builder: (_, state) {
                  return IntrinsicHeight(
                    child: Row(

                      children: [
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: bgColor),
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
                        const SizedBox(width: 5,),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: bgColor),
                            child: Row(
                              children: [
                                Row(
                                  children: [
                                    QuestCustomTabWidget(
                                        selectedTabIndex: state.tabIndex,
                                        tabIndex: 2,
                                        title: "All",
                                        onTap: () {
                                          context
                                              .read<FoodLedgerTabChangeBloc>()
                                              .add(TabChangeEvent(tabIndex: 2));
                                        }),
                                    if(state.tabIndex == 4 || state.tabIndex == 5)
                                      SvgPicture.asset(AppIcons.icVerticalDivider, height: 30,),
                                  ],
                                ),

                                Row(
                                  children: [
                                    QuestCustomTabWidget(
                                        selectedTabIndex: state.tabIndex,
                                        tabIndex: 3,
                                        title: "Year",
                                        onTap: () {
                                          context
                                              .read<FoodLedgerTabChangeBloc>()
                                              .add(TabChangeEvent(tabIndex: 3));
                                        }),
                                    if(state.tabIndex == 2 || state.tabIndex == 5)
                                      SvgPicture.asset(AppIcons.icVerticalDivider, height: 30,),
                                  ],
                                ),

                                Row(
                                  children: [
                                    QuestCustomTabWidget(
                                        selectedTabIndex: state.tabIndex,
                                        tabIndex: 4,
                                        title: "Month",
                                        onTap: () {
                                          context
                                              .read<FoodLedgerTabChangeBloc>()
                                              .add(TabChangeEvent(tabIndex: 4));
                                        }),
                                    if(state.tabIndex == 2 || state.tabIndex == 3)
                                      SvgPicture.asset(AppIcons.icVerticalDivider, height: 30,),
                                  ],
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
                      ],
                    ),
                  );
                }),
          ),
        ],
      ),
    );
  }
}