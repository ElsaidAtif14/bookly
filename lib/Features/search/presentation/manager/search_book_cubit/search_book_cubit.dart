import 'package:bloc/bloc.dart';
import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';
import 'package:bookly/Features/search/data/repos/search_repo.dart';
import 'package:equatable/equatable.dart';

part 'search_book_state.dart';

class SearchBookCubit extends Cubit<SearchBookState> {
  SearchBookCubit(this.searchRepo) : super(SearchBookInitial());
final SearchRepo searchRepo;
  Future<void> featchSearchedBook(String searched) async {
    emit(SearchBookLoading());
    var result=await searchRepo.fetchSearchBooks(searched: searched);
    result.fold((failure){
      emit(SearchBookFailure(failure.errMessage));
    }, (books){
      emit(SearchBookSuccess(books));
    });
  }
}
