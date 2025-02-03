import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger_page.dart';
import 'package:quest_health_ledger/src/features/food_ledger/food_ledger_main_menu.dart';
import 'package:quest_health_ledger/src/features/food_ledger/widgets/add_food_page.dart';
import 'package:quest_health_ledger/src/features/weight_ledger/weight_ledger.dart';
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
    const FastingLedgerPage(),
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
    return Scaffold(
      body: SafeArea(
        child: PageView.builder(
            itemCount:  _pages.length,
            controller: _pageController,
            // physics: const NeverScrollableScrollPhysics(),
            onPageChanged: (index){
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (ctx, index){
              return Column(
                children: [
                  Expanded(child: _pages[index]),
                  // const Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset('assets/images/pngs/u104.png', height: 25,),
                        Row(
                          children: [
                            _buildDotWidget(pageIndex: 0),
                            const SizedBox(width: 10,),
                            _buildDotWidget(pageIndex: 1),
                            const SizedBox(width: 10,),
                            _buildDotWidget(pageIndex: 2),
                          ],
                        ),
                       _currentIndex == 0 ? IconButton(onPressed: (){
                         PageOpenHelper.openPageFromBottom(context: context, child: const AddFoodPage());
                       }, icon: const Icon(Icons.add_rounded, color: Colors.white, size: 45,)) : const CircleAvatar(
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
        }),
      ),
    );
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
        radius: 13,
        backgroundColor: _currentIndex == pageIndex
            ? Colors.white
            : AppColors.primaryBgColor,
      ),
    );
  }
}