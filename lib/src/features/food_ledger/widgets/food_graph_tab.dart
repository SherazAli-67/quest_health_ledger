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
    Color verticalDividerColor = isDarkTheme ? AppColors.dividerColor : AppColors.dividerColorWhite;
    return Column(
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
                              Expanded(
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
                                    Opacity(
                                      opacity: (state.tabIndex == 4 ||
                                          state.tabIndex == 5)
                                          ? 1
                                          : 0,
                                      child: SvgPicture.asset(
                                        AppIcons.icVerticalDivider,
                                        height: 30,
                                        colorFilter: ColorFilter.mode(verticalDividerColor, BlendMode.srcIn),
                                      ),
                                    )
                                  ],
                                ),
                              ),

                              Expanded(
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
                                Opacity(
                                  opacity: (state.tabIndex == 2 || state.tabIndex == 5)
                                      ? 1
                                      : 0,
                                  child: SvgPicture.asset(
                                    AppIcons.icVerticalDivider,
                                    height: 30,
                                    colorFilter: ColorFilter.mode(verticalDividerColor, BlendMode.srcIn),
                                  ),
                                )
                              ],
                                ),
                              ),

                              Expanded(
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
                                Opacity(
                                  opacity: (state.tabIndex == 2 || state.tabIndex == 3)
                                      ? 1
                                      : 0,
                                  child: SvgPicture.asset(
                                    AppIcons.icVerticalDivider,
                                    height: 30,
                                    colorFilter: ColorFilter.mode(verticalDividerColor, BlendMode.srcIn),
                                  ),
                                )
                              ],
                                ),
                              ),

                              Expanded(
                                child: QuestCustomTabWidget(
                                    selectedTabIndex: state.tabIndex,
                                    tabIndex: 5,
                                    title: "Week",
                                    onTap: () {
                                      context
                                          .read<FoodLedgerTabChangeBloc>()
                                          .add(TabChangeEvent(tabIndex: 5));
                                    }),
                              )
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
    );
  }
}