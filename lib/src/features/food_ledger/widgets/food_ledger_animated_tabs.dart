import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc_cubit/food_ledger_tab_change/food_ledger_tab_change_bloc.dart';
import '../../../res/app_colors.dart';
import 'food_ledger_list_page.dart';

class AnimatedTabs extends StatefulWidget {
  const AnimatedTabs({super.key});

  @override
  _AnimatedTabsState createState() => _AnimatedTabsState();
}

class _AnimatedTabsState extends State<AnimatedTabs> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool showExpandedTabs = false;
  double tabBarHeight = 50.0;
  late FoodLedgerTabChangeBloc tabChangeBloc;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() {
    setState(() {
      showExpandedTabs = _tabController.index == 1;
      tabBarHeight = showExpandedTabs ? 80.0 : 50.0;
    });
  }
  @override
  Widget build(BuildContext context) {

    tabChangeBloc = BlocProvider.of<FoodLedgerTabChangeBloc>(context);
    return Column(
      children: [
        BlocBuilder<FoodLedgerTabChangeBloc, FoodLedgerTabChangeState>(
          builder: (ctx, state){
            return AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              height: tabBarHeight,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                child: state.tabIndex > 0 ? _expandedTabBar() : _defaultTabBar(),
              ),
            );
          },
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildContent("Ledger Content"),
              _buildContent("Graph Content"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _defaultTabBar() {
    return BlocBuilder<FoodLedgerTabChangeBloc, FoodLedgerTabChangeState>(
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
    );

  }

  Widget _expandedTabBar() {
    return BlocBuilder<FoodLedgerTabChangeBloc, FoodLedgerTabChangeState>(
        builder: (_, state) {
          return Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.primaryBgColor
            ),
            child:TabBar(
              controller: _tabController,
              isScrollable: true,
              // labelColor: Colors.black,
              // unselectedLabelColor: Colors.grey,
              // indicatorColor: Colors.blue,
              tabs: const [
                Tab(text: 'Overview'),
                Tab(text: 'Details'),
                Tab(text: 'Stats'),
                Tab(text: 'Insights'),
                Tab(text: 'Analysis'),
                Tab(text: 'Reports'),
              ],
            ),
          );
        }
    );
  }

  Widget _buildContent(String text) {
    return Center(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: Text(
          text,
          key: ValueKey<String>(text),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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