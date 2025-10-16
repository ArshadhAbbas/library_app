import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_app/model/bottom_navigation_item_model.dart';
import 'package:test_app/viewModel/bottom_navigation_view_model.dart';

class BottomNavigationView extends StatelessWidget {
  const BottomNavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    int bottomNavIndex = context.watch<BottomNavigationViewModel>().currentIndex;
    List<BottomNavigationItemModel> screensList = context.read<BottomNavigationViewModel>().screens;

    return Scaffold(
      extendBody: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF938772), Colors.black], begin: Alignment.topCenter, end: Alignment.bottomCenter),
            ),
          ),
          ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(color: Colors.black.withValues(alpha: 0.2)),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  title: Text(screensList[bottomNavIndex].title, style: TextStyle(color: Colors.white)),
                  centerTitle: true,
                ),
                Expanded(
                  child: IndexedStack(
                    index: bottomNavIndex,
                    children: screensList
                        .map(
                          (screen) => AnimatedOpacity(
                            opacity: bottomNavIndex == screen.index ? 1 : 0,
                            duration: const Duration(milliseconds: 300),
                            child: screen.screen,
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.2), width: 0.5)),
        ),
        height: kBottomNavigationBarHeight,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: screensList.map((screen) {
            bool isActive = bottomNavIndex == screen.index;
            return GestureDetector(
              onTap: () {
                context.read<BottomNavigationViewModel>().updateIndex(screen.index);
              },
              child: SizedBox(
                width: 50,
                child: Icon(isActive ? screen.activeIcon : screen.inActiveIcon, color: isActive ? Colors.yellow : Colors.white.withValues(alpha: 0.2)),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
