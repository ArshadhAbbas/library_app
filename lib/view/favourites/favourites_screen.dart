import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:test_app/model/books_model.dart';
import 'package:test_app/utils/hive_boxes.dart';
import 'package:test_app/viewModel/favorites_view_model.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    FavoritesViewModel favoritesViewModel = FavoritesViewModel();
    return ValueListenableBuilder(
      valueListenable: Hive.box<BooksModel>(HiveBoxes.favoritesBox).listenable(),
      builder: (context, favourites, child) => ListView.builder(
        itemBuilder: (context, index) {
          List<BooksModel> favBooks = favourites.values.toList();
          return ListTile(
            leading: CachedNetworkImage(imageUrl: favBooks[index].imageUrl, width: 50),
            title: Text(favBooks[index].title),

            subtitle: Text(favBooks[index].author, maxLines: 1),
            trailing: GestureDetector(
              onTap: () {
                favoritesViewModel.addOrRemoveBook(favBooks[index].id);
              },
              child: Icon(Icons.favorite, color: Colors.white),
            ),
          );
        },
        itemCount: favourites.length,
      ),
    );
  }
}
