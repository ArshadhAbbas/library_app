import 'package:hive_ce_flutter/hive_flutter.dart';

part 'books_model.g.dart';

@HiveType(typeId: 0)
class BooksModel {
  BooksModel({required this.id, required this.title, required this.author, required this.imageUrl,required this. description});

  @HiveField(0)
  final int id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String author;
  @HiveField(3)
  final String imageUrl;
  @HiveField(4)
  final String description;
}
