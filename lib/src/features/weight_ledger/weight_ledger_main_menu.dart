import 'dart:math';
import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/features/food_ledger/widgets/food_ledger_animated_tabs.dart';
import 'package:quest_health_ledger/src/features/weight_ledger/remaining_weight_ledger_widget.dart';
import 'package:quest_health_ledger/src/features/weight_ledger/weight_ledger_animated_tabs.dart';
import 'package:quest_health_ledger/src/features/weight_ledger/weight_ledger_edit_widget.dart';
import 'package:quest_health_ledger/src/widgets/title_row_widget.dart';


class WeightLedgerMainMenu extends StatefulWidget{
  const WeightLedgerMainMenu({super.key});

  @override
  State<WeightLedgerMainMenu> createState() => _WeightLedgerMainMenuState();
}

class _WeightLedgerMainMenuState extends State<WeightLedgerMainMenu> with TickerProviderStateMixin{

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
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Column(
        children: [
          Column(
            children: [
              const TitleRowWidget(pageTitle: "WEIGHT LEDGER", title: "QUEST*",),
              const SizedBox(height: 10,),
              Center(
                child:  SizedBox(
                  height: 165,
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
                              ? RemainingWeightWidget(toggleCardTap: _toggleCard,)
                              : Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.identity()..rotateY(pi),
                              child: WeightGoaEditWidget(toggleCardTap: _toggleCard,)
                          ),
                        );
                      },
                    ),
                ),
                ),
            ],
          ),
          const Expanded(child:WeightLedgerAnimatedTabs())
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