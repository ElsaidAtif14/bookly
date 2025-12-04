import 'package:bloc/bloc.dart';
import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';
import 'package:bookly/Features/Home/data/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'newset_book_state.dart';

class NewsetBookCubit extends Cubit<NewsetBookState> {
  final HomeRepo homeRepo;

  NewsetBookCubit(this.homeRepo) : super(NewsetBookInitial());

  Future<void> fechNewsetBooks() async {
    emit(NewsetBookLoading());
    var result = await homeRepo.fetchNewstBooks();
    result.fold(
      (failure) {
        emit(NewsetBookFailure(failure.errMessage));
      },
      (books) {
        emit(NewsetBookSuccess(books));
      },
    );
  }
}
