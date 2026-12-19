import 'package:bookly/Features/Home/data/book_model/book_model.dart';
import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/constants.dart';
import 'package:bookly/core/utils/api_keys.dart';
import 'package:bookly/core/utils/api_service.dart';
import 'package:bookly/core/utils/functions/save_books.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive.dart';

abstract class HomeRemoteDataSource {
  Future<List<BookEntity>> fetchFeaturedBooks({int pageNumber = 0});
  Future<List<BookEntity>> fetchNewestBooks({int pageNumber = 0});
  Future<List<BookEntity>> fetchSimilarBooks({int pageNumber = 0});
}
class HomeRemoteDataSourceImp extends HomeRemoteDataSource{
  final ApiService apiService;

  new(this.apiService);
  @override
  Future<List<BookEntity>> fetchFeaturedBooks({int pageNumber = 0}) async{
    var data = await apiService.get(endPoint: 'volumes?key=${ApiKeys.googleBooksApiKey}&startIndex=${pageNumber* 10}&q=programming');
    List<BookEntity> books = getBooksList(data);
    saveBooks(books, kFeaturedBox);
    return books;
    
  }

  


  @override
  Future<List<BookEntity>> fetchNewestBooks({int pageNumber = 0})async{
    var data = await apiService.get(endPoint: 'volumes?key=${ApiKeys.googleBooksApiKey}&startIndex=${pageNumber* 10}&q=software&Sorting=newest');
    List<BookEntity> books = getBooksList(data);
    saveBooks(books, kNewestBox);
    return books;
    
  }


  

  @override
  Future<List<BookEntity>> fetchSimilarBooks({int pageNumber = 0}) async{
    var data = await apiService.get(endPoint: 'volumes?key=${ApiKeys.googleBooksApiKey}&startIndex=${pageNumber* 10}&q=computer science&Sorting=relevance');
    List<BookEntity> books=getBooksList(data);
    saveBooks(books, kSimilarBox);
    return books;

  }

  List<BookEntity> getBooksList(Map<String, dynamic> data) {
     List<BookEntity> books = [];
    for(var bookMap in data['items']){
      books.add(BookModel.fromJson(bookMap));
    }
    return books;
  }
}