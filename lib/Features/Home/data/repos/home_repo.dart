import 'package:bookly/Core/errors/failures.dart';
import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<BookModel>>> fetchNewstBooks();
  Future<Either<Failure, List<BookModel>>> fetchFeaturedBooks();
 Future<Either<Failure, List<BookModel>>> fetchSimilarBooks(
      {required String category});
}
