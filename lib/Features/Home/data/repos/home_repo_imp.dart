import 'package:bookly/Features/Home/data/data_sources/home_local_data_source.dart';
import 'package:bookly/Features/Home/data/data_sources/home_remote_data_source.dart';
import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/Features/Home/domain/repos/home_repo.dart';
import 'package:bookly/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImp extends HomeRepo{

  final HomeRemoteDataSource homeRemoteDataSource;
  final HomeLocalDataSource homeLocalDataSource;

  HomeRepoImp({required this.homeRemoteDataSource, required this.homeLocalDataSource});
  
  @override
  Future<Either<Failure, List<BookEntity>>> fetchFeaturedBooks({int pageNumber = 0})async {
    try{
      List<BookEntity> books;
      books = homeLocalDataSource.fetchFeaturedBooks(pageNumber: pageNumber);
      if(books.isNotEmpty){
        return right(books);
      }
      books = await homeRemoteDataSource.fetchFeaturedBooks(pageNumber: pageNumber);
      return right(books);
    } catch(e){
      if(e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookEntity>>> fetchNewestBooks({int pageNumber = 0}) async{
    try{
      List<BookEntity> books;
      books = homeLocalDataSource.fetchNewestBooks(pageNumber: pageNumber);
      if(books.isNotEmpty){
        return right(books);
      }
      books = await homeRemoteDataSource.fetchNewestBooks(pageNumber: pageNumber);
      return right(books);
    } catch(e){
      if(e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookEntity>>> fetchSimilartBooks({int pageNumber = 0}) async{
    try{
      List<BookEntity> books;
      books = homeLocalDataSource.fetchSimilarBooks(pageNumber: pageNumber);
      if(books.isNotEmpty){
        return right(books);
      }
      books = await homeRemoteDataSource.fetchSimilarBooks(pageNumber: pageNumber);
      return right(books);
    } catch(e){
      if(e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

}