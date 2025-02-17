import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/features/food_ledger/food_ledger_main_menu.dart';
import 'package:quest_health_ledger/src/features/food_ledger/widgets/add_food_page.dart';
import 'package:quest_health_ledger/src/features/settings/quest_settings_page.dart';
import 'package:quest_health_ledger/src/features/weight_ledger/add_weight_page.dart';
import 'package:quest_health_ledger/src/features/weight_ledger/weight_ledger_main_menu.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/fasting_home_page.dart';
import 'package:quest_health_ledger/src/helpers/page_open_helper.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';

class MainMenuPage extends StatefulWidget{
  const MainMenuPage({super.key});

  @override
  State<MainMenuPage> createState() => _MainMenuPageState();
}

class _MainMenuPageState extends State<MainMenuPage> {
  late PageController _pageController;
  final List<Widget> _pages = [
    const FoodLedgerMainMenu(),
    const FastingHomePage(),
    const WeightLedgerMainMenu()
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
    return Scaffold(
      body: SafeArea(
        child: PageView.builder(
            itemCount:  _pages.length,
            controller: _pageController,
            // physics: const NeverScrollableScrollPhysics(),
            onPageChanged: (index)=> setState(()=> _currentIndex = index),
            itemBuilder: (ctx, index){
              return Column(
                children: [
                  Expanded(child: _pages[index]),
                  // const Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: AppBar(
                      leading: GestureDetector(
                          onTap: (){
                            PageOpenHelper.openPageFromBottom(context: context, child: const QuestSettingsPage());
                          },
                          child: Image.asset(AppIcons.icSettings,)),
                      leadingWidth: 25,
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildDotWidget(pageIndex: 0),
                          const SizedBox(width: 10,),
                          _buildDotWidget(pageIndex: 1),
                          const SizedBox(width: 10,),
                          _buildDotWidget(pageIndex: 2),
                        ],
                      ),
                      centerTitle: true,
                      actions: [
                        Padding(padding: const EdgeInsets.symmetric(horizontal: 10),child:  _currentIndex != 1
                            ? GestureDetector(
                            onTap: () {
                              if(_currentIndex == 0){
                                PageOpenHelper.openPageFromBottom(
                                    context: context,
                                    child: const AddFoodPage());
                              }else{
                                PageOpenHelper.openPageFromBottom(
                                    context: context,
                                    child: const AddWeightPage());
                              }

                            },
                            child: Image.asset(
                              AppIcons.icAddDisabled,
                              height: 25,
                            ))
                            : const CircleAvatar(
                          radius: 14,
                          backgroundColor: AppColors.primaryBgColor,
                          child: CircleAvatar(
                            radius: 12,
                            backgroundColor: Colors.black,
                            child: CircleAvatar(
                              radius: 9,
                              backgroundColor: AppColors.primaryBgColor,
                            ),
                          ),
                        ),)
                      ],
                    ),
                  )
                ],
              );
        }),
      ),
    );
  }

  Widget _buildDotWidget({required int pageIndex,}) {
    bool isSelected = _currentIndex == pageIndex;
    return GestureDetector(
      onTap: () {
        _pageController.animateToPage(
          pageIndex,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      child: CircleAvatar(
        radius: isSelected ? 10 : 11,
        backgroundColor: isSelected
            ? Colors.white
            : AppColors.primaryBgColor,
      ),
    );
  }
}