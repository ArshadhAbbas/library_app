import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:test_app/hive_registrar.g.dart';
import 'package:test_app/model/books_model.dart';
import 'package:test_app/utils/app_theme.dart';
import 'package:test_app/utils/hive_boxes.dart';
import 'package:test_app/view/bottom_navigation/bottom_navigation_view.dart';
import 'package:test_app/viewModel/bottom_navigation_view_model.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapters();
  await Hive.openBox<BooksModel>(HiveBoxes.favoritesBox);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BottomNavigationViewModel()),
      ],
      child: MaterialApp(
        darkTheme: AppTheme.themeData,
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const BottomNavigationView(),
      ),
    );
  }
}
