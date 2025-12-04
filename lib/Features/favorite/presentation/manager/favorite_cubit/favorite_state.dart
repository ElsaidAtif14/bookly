import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';

abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesUpdated extends FavoritesState {
  final List<BookModel> favorites;
  FavoritesUpdated(this.favorites);
}
