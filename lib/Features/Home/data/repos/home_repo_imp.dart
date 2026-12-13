import 'package:bookly/Features/Home/data/data_sources/home_local_data_source.dart';
import 'package:bookly/Features/Home/data/data_sources/home_remote_data_source.dart';
import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/Features/Home/domain/repos/home_repo.dart';
import 'package:bookly/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

class HomeRepoImp extends HomeRepo{

  final HomeRemoteDataSource homeRemoteDataSource;
  final HomeLocalDataSource homeLocalDataSource;

  HomeRepoImp({required this.homeRemoteDataSource, required this.homeLocalDataSource});
  
  @override
  Future<Either<Failure, List<BookEntity>>> fetchFeaturedBooks()async {
    try{
      var booksList = await homeLocalDataSource.fetchFeaturedBooks();
      if(booksList.isNotEmpty){
        return right(booksList);
      }
      var books = await homeRemoteDataSource.fetchFeaturedBooks();
      return right(books);
    } catch(e){
      return left(Failure());
    }
  }

  @override
  Future<Either<Failure, List<BookEntity>>> fetchNewestBooks() {
    // TODO: implement fetchNewestBooks
    throw UnimplementedError();
  }

}