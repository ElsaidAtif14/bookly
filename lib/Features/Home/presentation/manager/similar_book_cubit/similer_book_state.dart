part of 'similer_book_cubit.dart';

abstract class SimilerBookState extends Equatable {
  const SimilerBookState();

  @override
  List<Object> get props => [];
}

class SimilerBookInitial extends SimilerBookState {}class SimilarBooksFailure extends SimilerBookState {
  final String errMessage;

  const SimilarBooksFailure(this.errMessage);
}

class SimilarBooksSuccess extends SimilerBookState {
  final List<BookModel> books;

  const SimilarBooksSuccess(this.books);
}

class SimilarBooksLoading extends SimilerBookState {}

