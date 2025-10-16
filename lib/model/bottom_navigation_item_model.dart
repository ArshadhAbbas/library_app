import 'package:flutter/widgets.dart';

class BottomNavigationItemModel {
  BottomNavigationItemModel({required this.index, required this.screen, required this.activeIcon, required this.inActiveIcon, required this.title});
  final int index;
  final Widget screen;
  final IconData activeIcon;
  final IconData inActiveIcon;
  final String title;
}
