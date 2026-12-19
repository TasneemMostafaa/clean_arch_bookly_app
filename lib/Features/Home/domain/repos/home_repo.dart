import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<BookEntity>>> fetchFeaturedBooks({int pageNumber = 0});
  Future<Either<Failure, List<BookEntity>>> fetchNewestBooks({int pageNumber = 0});
  Future<Either<Failure, List<BookEntity>>> fetchSimilartBooks({int pageNumber = 0});
}
