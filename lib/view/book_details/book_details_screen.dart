import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart' show Box, Hive, BoxX;
import 'package:test_app/model/books_model.dart';
import 'package:test_app/utils/hive_boxes.dart';
import 'package:test_app/viewModel/favorites_view_model.dart';

class BookDetailsScreen extends StatelessWidget {
  const BookDetailsScreen({super.key, required this.booksModel});
  final BooksModel booksModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black.withValues(alpha: 0.2),
        elevation: 0,
        title: Text(booksModel.title),
        actions: [
          ValueListenableBuilder<Box<BooksModel>>(
            valueListenable: Hive.box<BooksModel>(HiveBoxes.favoritesBox).listenable(),
            builder: (context, favoritesBox, child) {
              final bool isFavorite = favoritesBox.values.any((b) => b.id == booksModel.id);
              return GestureDetector(
                onTap: () {
                  FavoritesViewModel().addOrRemoveBook(booksModel.id);
                },
                child: Icon(isFavorite ? Icons.favorite_sharp : Icons.favorite_border_outlined, color: Colors.white),
              );
            },
          ),
          SizedBox(width: 20,)
        ],
      ),
      body: Stack(
        children: [
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: CachedNetworkImage(imageUrl: booksModel.imageUrl, fit: BoxFit.cover),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.transparent, Colors.black.withOpacity(0.8)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height / 2,
              margin: EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(booksModel.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(booksModel.author, style: TextStyle(color: Colors.grey[700])),
                    SizedBox(height: 12),
                    Expanded(child: SingleChildScrollView(child: Text(booksModel.description))),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
