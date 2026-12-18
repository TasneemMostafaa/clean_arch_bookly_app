import 'package:bloc/bloc.dart';
import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/Features/Home/domain/use_cases/fetch_newest_bools_use_case.dart';
import 'package:meta/meta.dart';

part 'newest_books_state.dart';

class NewestBooksCubit extends Cubit<NewestBooksState> {
  NewestBooksCubit(this.NewestBooksUseCase) : super(NewestBooksInitial());

  final FetchNewestBooksUseCase NewestBooksUseCase;

  Future<void> fetchNewestBooks ({int pageNumber=0 }) async {
    emit(NewestBooksLoading());
    var result = await NewestBooksUseCase.call(pageNumber);
    result.fold((failure){
      emit(NewestBooksFailure(failure.message));
    },
    (books){emit(NewestBooksSuccess(books));
    });
    
  }
}
