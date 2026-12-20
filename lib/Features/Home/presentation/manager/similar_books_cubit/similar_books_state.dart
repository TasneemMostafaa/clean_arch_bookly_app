part of 'similar_books_cubit.dart';

@immutable
sealed class SimilarBooksState {}

final class SimilarBooksInitial extends SimilarBooksState {}

final class SimilarBooksLoading extends SimilarBooksState {}

final class SimilarBooksFailure extends SimilarBooksState {
  final String errorMessage;

  new(this.errorMessage);
}

final class SimilarBooksSuccess extends SimilarBooksState {
  final List<BookEntity> books;

  new(this.books);
}

final class SimilarBooksPaginationLoading extends SimilarBooksState {}

final class SimilarBooksPaginationFailure extends SimilarBooksState {
  final String errorMessage;

  new(this.errorMessage);
}
