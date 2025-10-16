import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:test_app/model/books_model.dart';
import 'package:test_app/utils/books_list.dart';
import 'package:test_app/utils/hive_boxes.dart';

class FavoritesViewModel {
  final List<BooksModel> books = BooksList().booksList;
  Box<BooksModel> get favBox => Hive.box<BooksModel>(HiveBoxes.favoritesBox);

  void addOrRemoveBook(int id) {
    final book = books.firstWhere((b) => b.id == id, orElse: () => throw Exception('Book not found'));
    final exists = favBox.values.any((e) => e.id == id);

    if (exists) {
      final index = favBox.values.toList().indexWhere((e) => e.id == id);
      if (index != -1) {
        favBox.deleteAt(index);
      }
    } else {
      favBox.add(book);
    }
  }
}
