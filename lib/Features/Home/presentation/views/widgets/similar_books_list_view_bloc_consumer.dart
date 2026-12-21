import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/Features/Home/presentation/manager/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/similar_books_list_view.dart';
import 'package:bookly/core/utils/styles.dart';
import 'package:bookly/core/widgets/custom_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimilarBooksListViewBlocConsumer extends StatefulWidget {
  const new({super.key});

  @override
  State<SimilarBooksListViewBlocConsumer> createState() => _SimilarBooksListViewBlocConsumerState();
}

class _SimilarBooksListViewBlocConsumerState extends State<SimilarBooksListViewBlocConsumer> {
  List<BookEntity> books = [];
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SimilarBooksCubit, SimilarBooksState>(
      listener: (context, state) {
         if (state is SimilarBooksSuccess) {
          books.addAll(state.books);
        }
        if (state is SimilarBooksPaginationFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage, style: Styles.titleStyle16),
              duration: const Duration(seconds: 3),
            ),
          );
        }
      },
      builder: (context, state) {
        if(state is SimilarBooksSuccess|| state is SimilarBooksPaginationFailure|| state is SimilarBooksPaginationLoading){
          return SimilarBooksListView(books:books);
        }
        else if( state is SimilarBooksFailure){
          return CustomErrorWidget(errorMessage: state.errorMessage);
        }
        else{
          return CircularProgressIndicator();
        }
      },
    );
  }
}