import 'dart:math';
import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/features/food_ledger/food_ledger_tab.dart';
import 'package:quest_health_ledger/src/features/food_ledger/widgets/food_graph_page.dart';
import 'package:quest_health_ledger/src/features/food_ledger/widgets/food_graph_tab.dart';

import 'food_ledger_list_page.dart';

class FoodLedgerAnimatedTabs extends StatefulWidget {
  const FoodLedgerAnimatedTabs({super.key});

  @override
  FoodLedgerAnimatedTabsState createState() => FoodLedgerAnimatedTabsState();
}

class FoodLedgerAnimatedTabsState extends State<FoodLedgerAnimatedTabs> with TickerProviderStateMixin{
  final PageController _pageController = PageController();


  late AnimationController _controller;
  late Animation<double> _animation;
  bool _showLedgersPage = true;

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
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 65,
          child: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(), // Disable swipe, only allow tap-based scroll
            children: [
              FoodLedgerTab(toggleTabs: (){
                _scrollToPage(1);
                _toggleCard();
              }),
              FoodGraphTab(toggleView: (){
                _scrollToPage(0);
                _toggleCard();
              })
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Center(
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
                        ? const FoodLedgerListPage(key: ValueKey(0))
                        : Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()..rotateY(pi),
                        child: const FoodGraphPage()
                    ),
                  );
                },
              ),),
          ),
        ),
      ],
    );
  }

  void _toggleCard() {
    if (_showLedgersPage) {
      _controller.forward(); // Animate forward to flip
    } else {
      _controller.reverse(); // Animate backward to flip back
    }
    setState(() => _showLedgersPage = !_showLedgersPage);
  }

  void _scrollToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }
}
