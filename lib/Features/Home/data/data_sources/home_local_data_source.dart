import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/constants.dart';
import 'package:hive_ce/hive.dart';

abstract class HomeLocalDataSource {
  List<BookEntity> fetchFeaturedBooks({required int pageNumber});
  List<BookEntity> fetchNewestBooks({required int pageNumber});
  List<BookEntity> fetchSimilarBooks({required int pageNumber});
}

class HomeLocalDataSourceImp extends HomeLocalDataSource{
  @override
  List<BookEntity> fetchFeaturedBooks({int pageNumber = 0}) {

    int startIndex = pageNumber * 10;
    int endIndex = (pageNumber+1) * 10;
    var box = Hive.box<BookEntity>(kFeaturedBox);
    int length = box.values.length;
    if(startIndex>= length || endIndex > length){
      return [];
    }
    return box.values.toList().sublist(startIndex , endIndex);
  }

  @override
  List<BookEntity> fetchNewestBooks({int pageNumber = 0}) {
    int startIndex = pageNumber * 10;
    int endIndex = (pageNumber+1) * 10;
   var box = Hive.box<BookEntity>(kNewestBox);
    int length = box.values.length;
    if(startIndex>= length || endIndex > length){
      return [];
    }
   return box.values.toList().sublist(startIndex, endIndex);
  }

  @override
  List<BookEntity> fetchSimilarBooks({required int pageNumber}) {
    int startIndex = pageNumber * 10;
    int endIndex = (pageNumber+1) * 10;
    var box = Hive.box<BookEntity>(kSimilarBox);
    int length = box.values.length;
    if(startIndex>= length || endIndex > length){
      return [];
    }
    return box.values.toList().sublist(startIndex , endIndex);
  }
}