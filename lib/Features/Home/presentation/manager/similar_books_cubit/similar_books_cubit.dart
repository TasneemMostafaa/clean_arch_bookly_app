import 'package:bloc/bloc.dart';
import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:meta/meta.dart';

part 'similar_books_state.dart';

class SimilarBooksCubit extends Cubit<SimilarBooksState> {
  SimilarBooksCubit() : super(SimilarBooksInitial());
}
