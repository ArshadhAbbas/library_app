import 'package:flutter/material.dart';
import 'package:test_app/model/bottom_navigation_item_model.dart';
import 'package:test_app/view/home/home_screen.dart';
import 'package:test_app/view/user/user_screen.dart';
import 'package:test_app/view/favourites/favourites_screen.dart';

class BottomNavigationViewModel extends ChangeNotifier {
  List<BottomNavigationItemModel> screens = [
    BottomNavigationItemModel(index: 0, screen: HomeScreen(), inActiveIcon: Icons.home_outlined, activeIcon: Icons.home, title: "Home"),
    BottomNavigationItemModel(index: 1, screen: FavouritesScreen(), inActiveIcon: Icons.favorite_border, activeIcon: Icons.favorite, title: "Wish List"),
    BottomNavigationItemModel(index: 2, screen: UserScreen(), inActiveIcon: Icons.person_outline_rounded, activeIcon: Icons.person, title: "User"),
  ];
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;
  void updateIndex(int newIndex) {
    _currentIndex = newIndex;
    notifyListeners();
  }
}
