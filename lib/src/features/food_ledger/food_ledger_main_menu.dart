import 'dart:math';
import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/features/food_ledger/calories_remain_widget.dart';
import 'package:quest_health_ledger/src/features/food_ledger/daily_calories_limit_edit.dart';
import 'package:quest_health_ledger/src/features/food_ledger/widgets/food_ledger_animated_tabs.dart';
import 'package:quest_health_ledger/src/widgets/title_row_widget.dart';


class FoodLedgerMainMenu extends StatefulWidget{
  const FoodLedgerMainMenu({super.key});

  @override
  State<FoodLedgerMainMenu> createState() => _FoodLedgerMainMenuState();
}

class _FoodLedgerMainMenuState extends State<FoodLedgerMainMenu> with TickerProviderStateMixin{

  late AnimationController _controller;
  late Animation<double> _animation;
  bool _showDailyLimit = false;

  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: Column(
        children: [
          Column(
            children: [
              const TitleRowWidget(pageTitle: "FOOD LEDGER", title: 'QUEST*',),
              const SizedBox(height: 10,),
              Center(
                child: AnimatedBuilder(
                  animation: _animation,
                  builder: (context, child) {
                    // Calculate rotation angle
                    final angle = _animation.value * pi;
                    final isFront = angle <= pi / 2; // Check which side is visible

                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001) // Perspective effect
                        ..rotateY(angle), // Apply Y-axis rotation
                      child: isFront
                          ? CaloriesRemainWidget(toggleCardTap: _toggleCard,)
                          : Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()..rotateY(pi),
                          child: DailyCaloriesLimitEdit(toggleCardTap: _toggleCard,)
                      ),
                    );
                  },
                ),),
              const SizedBox(height: 20,),
            ],
          ),

          const Expanded(child:FoodLedgerAnimatedTabs())
        ],
      ),
    );
  }

  void _toggleCard() {
    if (_showDailyLimit) {
      _controller.forward(); // Animate forward to flip
    } else {
      _controller.reverse(); // Animate backward to flip back
    }
    setState(() => _showDailyLimit = !_showDailyLimit);
  }
}