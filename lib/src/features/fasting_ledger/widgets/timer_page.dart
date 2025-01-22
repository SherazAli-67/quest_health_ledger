import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/widgets/timer_pages/timer_main_page.dart';
import 'package:quest_health_ledger/src/features/food_ledger/food_ledger_page.dart';
import 'package:quest_health_ledger/src/features/weight_ledger/weight_ledger.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';

import '../../../bloc_cubit/main_menu_bloc/main_menu_bloc.dart';

class TimerPage extends StatefulWidget{
  const TimerPage({super.key});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  late PageController _pageController;
  final List<Widget> _pages = [
    const FoodLedgerPage(),
    const TimerMainPage(),
    const WeightLedger()
  ];
  int _currentIndex = 1;
  @override
  void initState() {
    _pageController = PageController(initialPage: 1);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
        itemCount:  _pages.length,
        controller: _pageController,
        onPageChanged: (index){
          setState(() {
            _currentIndex = index;
          });
        },
        itemBuilder: (ctx, index){
          return Column(
            children: [
              BlocBuilder<MainMenuTabChangeBloc, MainMenuState>(
                  builder: (_, state) {
                    return Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: AppColors.primaryBgColor
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: _buildTabWidget(
                                selectedTabIndex: state.tabIndex,
                                tabIndex: 0,
                                title: "Timer",
                                onTap: ()=> context.read<MainMenuTabChangeBloc>().add(TabChangeEvent(tabIndex: 0))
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
                              child: _buildTabWidget(
                                  selectedTabIndex: state.tabIndex,
                                  tabIndex: 2,
                                  title: "Graph",
                                  onTap: ()=> context.read<MainMenuTabChangeBloc>().add(TabChangeEvent(tabIndex: 2))

                              ))
                        ],
                      ),
                    );
                  }
              ),
              const SizedBox(height: 20,),

              Expanded(child: _pages[index]),
              // const Spacer(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(AppIcons.icLogoGrey, height: 25,),
                    Row(
                      children: [
                        _buildDotWidget(pageIndex: 0),
                        const SizedBox(width: 5,),
                        _buildDotWidget(pageIndex: 1),
                        const SizedBox(width: 5,),
                        _buildDotWidget(pageIndex: 2),
                      ],
                    ),
                    const CircleAvatar(
                      radius: 15,
                      backgroundColor: AppColors.primaryBgColor,
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.black,
                        child: CircleAvatar(
                          radius: 9,
                          backgroundColor: AppColors.primaryBgColor,
                        ),
                      ),

                    )
                  ],
                ),
              )
            ],
          );
    });
  }

  Widget _buildDotWidget({required int pageIndex,}) {

    return GestureDetector(
      onTap: () {
        _pageController.animateToPage(
          pageIndex,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      child: CircleAvatar(
        radius: 10,
        backgroundColor: _currentIndex == pageIndex
            ? Colors.grey
            : Colors.grey.withOpacity(0.2),
      ),
    );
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
        padding: const EdgeInsets.all(6),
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
        borderRadius: BorderRadius.circular(5),
        color: Colors.white
    );
  }
}