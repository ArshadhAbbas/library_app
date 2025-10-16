import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:test_app/model/books_model.dart';
import 'package:test_app/utils/books_list.dart';
import 'package:test_app/utils/hive_boxes.dart';
import 'package:test_app/view/book_details/book_details_screen.dart';
import 'package:test_app/viewModel/favorites_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<BooksModel> books = BooksList().booksList;
    books.shuffle();
    FavoritesViewModel favoritesViewModel = FavoritesViewModel();
    return ListView.builder(
      padding: EdgeInsets.all(10),
      itemBuilder: (context, index) => InkWell(
        onTap: () {
          Navigator.push(context, CupertinoPageRoute(builder: (context) => BookDetailsScreen(booksModel: books[index])));
        },
        child: Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 5, offset: Offset(0, 2))],
          ),

          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Stack(
                  alignment: AlignmentGeometry.bottomLeft,
                  children: [
                    CachedNetworkImage(
                      imageUrl: books[index].imageUrl,
                      imageBuilder: (context, imageProvider) => Stack(
                        children: [
                          Container(
                            height: MediaQuery.sizeOf(context).height / 2,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
                            ),
                          ),
                          Container(
                            height: MediaQuery.sizeOf(context).height / 2,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.transparent, Colors.black.withValues(alpha: 0.7)],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ],
                      ),
                      placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                      errorWidget: (context, url, error) => const Icon(Icons.error),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ValueListenableBuilder<Box<BooksModel>>(
                          valueListenable: Hive.box<BooksModel>(HiveBoxes.favoritesBox).listenable(),
                          builder: (context, favoritesBox, child) {
                            final bool isFavorite = favoritesBox.values.any((b) => b.id == books[index].id);
                            return GestureDetector(
                              onTap: () {
                                favoritesViewModel.addOrRemoveBook(books[index].id);
                              },
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.4),borderRadius: BorderRadius.circular(50)),
                                child: Icon(isFavorite ? Icons.favorite_sharp : Icons.favorite_border_outlined, color: Colors.white),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        books[index].title,
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              Text(books[index].description, maxLines: 3, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      ),
      itemCount: books.length,
    );
  }
}
