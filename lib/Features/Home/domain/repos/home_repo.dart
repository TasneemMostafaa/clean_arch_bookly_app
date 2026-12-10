import 'package:bookly/Features/Home/domain/entities/book_entity.dart';

abstract class HomeRepo {

  Future <List<BookEntity>> fetchFeaturedBooks();
  Future <List<BookEntity>> fetchNewestBooks();
}