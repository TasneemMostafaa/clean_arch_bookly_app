import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/constants.dart';
import 'package:hive_ce/hive.dart';

void saveBooks(List<BookEntity> books, String boxName) {
    var box = Hive.box<BookEntity>(boxName);
    box.addAll(books);
  }