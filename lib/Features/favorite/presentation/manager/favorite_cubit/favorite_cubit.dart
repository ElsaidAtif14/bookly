import 'package:bloc/bloc.dart';
import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';
import 'package:bookly/Features/favorite/presentation/manager/favorite_cubit/favorite_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial());

  List<BookModel> favorites = [];

  void toggleFavorite(BookModel book) {
    if (favorites.contains(book)) {
      favorites.remove(book);
    } else {
      favorites.add(book);
    }

    emit(FavoritesUpdated(List.from(favorites)));
  }

  bool isFavorite(BookModel book) {
    return favorites.contains(book);
  }
}
