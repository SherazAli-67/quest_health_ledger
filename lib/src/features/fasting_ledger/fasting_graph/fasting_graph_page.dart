import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';
import '../../../res/app_icons.dart';
import 'fasting_graph_chart_widget.dart';

class FastingGraphPage extends StatefulWidget{
  const FastingGraphPage({super.key});

  @override
  State<FastingGraphPage> createState() => _FastingGraphPageState();
}

class _FastingGraphPageState extends State<FastingGraphPage> {
  int selectedTabIndex = 0;
  String? selectedDate;
  String? selectedHours;
  late  bool isDarkTheme;
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FastingProvider>(context);
    isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;

    return SizedBox(
      width: double.infinity,
      child: Card(
        color: bgColor,
        child: Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(left: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: bgColor
                ),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: _buildTabWidget(
                                  tabIndex: 0,
                                  title: "All",
                              ),
                            ),
                            if(selectedTabIndex == 2 || selectedTabIndex == 3)
                              SvgPicture.asset(AppIcons.icVerticalDivider, height: 30,),
                          ],
                        ),
                      ),

                      Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: _buildTabWidget(
                                  tabIndex: 1,
                                  title: "Year",
                                ),
                              ),
                              if(selectedTabIndex == 0 || selectedTabIndex == 3)
                                SvgPicture.asset(AppIcons.icVerticalDivider, height: 30,),
                            ],
                          ),),

                      Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: _buildTabWidget(
                                  tabIndex: 2,
                                  title: "Month",
                                ),
                              ),
                              if(selectedTabIndex == 0 || selectedTabIndex == 1)
                                SvgPicture.asset(AppIcons.icVerticalDivider, height: 30,),
                            ],
                          )
                      ),

                      Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [

                              Expanded(
                                child: _buildTabWidget(
                                  tabIndex: 3,
                                  title: "Week",

                                ),
                              ),
                            ],
                          ))
                    ],
                  ),
                ),
              ),
              const Divider(),
              if(selectedDate != null && selectedHours != null)
                Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Text(selectedDate!, textAlign: TextAlign.center, style: AppTextStyles.headingTextStyle.copyWith(fontSize: 22),),
                  const SizedBox(
                    width: 10,
                  ),
                  const CircleAvatar(
                    radius: 3,
                    backgroundColor: Colors.white,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(selectedHours!, textAlign: TextAlign.center,  style: AppTextStyles.headingTextStyle.copyWith(fontSize: 22),),
                ],
              ),
              Expanded(child: FastingGraphChartWidget(fastingData: provider.completedFastList, trackedHours: trackedHours,))
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabWidget(
      {required int tabIndex,
        required String title,
      }) {
    bool isSelected = tabIndex == selectedTabIndex;
    Color textColor = isDarkTheme && isSelected ? Colors.black : !isDarkTheme && isSelected ? Colors.white : isDarkTheme ? Colors.white : Colors.black;
    return GestureDetector(
      onTap: ()=> setState(()=>  selectedTabIndex = tabIndex),
      child: Container(
        padding: const EdgeInsets.all(4),
        margin: const EdgeInsets.all(5),
        decoration: isSelected ? BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isDarkTheme ? Colors.white : Colors.black
        ): null,
        child:  Text(
          title,
          textAlign: TextAlign.center,
          style:  TextStyle(fontSize: 18, color: textColor),
        ),
      ),
    );
  }



  void trackedHours(String date, String hours){
    selectedDate = date;
    selectedHours = hours;
    setState(() {});
  }

}