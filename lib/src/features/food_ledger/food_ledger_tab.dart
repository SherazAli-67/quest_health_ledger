import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/widgets/quest_custom_tab_widget.dart';

import '../../bloc_cubit/food_ledger_tab_change/food_ledger_tab_change_bloc.dart';
import '../../res/app_colors.dart';

class LedgerTab extends StatelessWidget {
  const LedgerTab({
    super.key,
    required this.toggleTabs
  });

  final VoidCallback toggleTabs;

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    return Column(
      children: [
        BlocBuilder<FoodLedgerTabChangeBloc, FoodLedgerTabChangeState>(
            builder: (_, state) {
              return Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: bgColor),
                child: IntrinsicHeight(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: QuestCustomTabWidget(
                                  selectedTabIndex: state.tabIndex,
                                  tabIndex: 0,
                                  title: "Ledger",
                                  onTap: () {
                                    context
                                        .read<FoodLedgerTabChangeBloc>()
                                        .add(TabChangeEvent(tabIndex: 0));
                                    toggleTabs();
                                  }),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                          child: QuestCustomTabWidget(
                              selectedTabIndex: state.tabIndex,
                              tabIndex: 1,
                              title: "Graph",
                              onTap: () {
                                context
                                    .read<FoodLedgerTabChangeBloc>()
                                    .add(TabChangeEvent(tabIndex: 2));
                                toggleTabs();
                              })),
                    ],
                  ),
                ),
              );
            }),
      ],
    );
  }
}
