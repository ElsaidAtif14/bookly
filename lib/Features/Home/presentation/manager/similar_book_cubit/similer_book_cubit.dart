import 'package:bloc/bloc.dart';
import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';
import 'package:bookly/Features/Home/data/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'similer_book_state.dart';

class SimilerBookCubit extends Cubit<SimilerBookState> {
  SimilerBookCubit(this.homeRepo) : super(SimilerBookInitial());

  final HomeRepo homeRepo;

  Future<void> fechsimilarBooks( String? category) async {
    emit(SimilarBooksLoading());
    var result = await homeRepo.fetchSimilarBooks(category: category??'newset');
    result.fold(
      (failure) {
        emit(SimilarBooksFailure(failure.errMessage));
      },
      (books) {
        emit(SimilarBooksSuccess(books));
      },
    );
  }
}
