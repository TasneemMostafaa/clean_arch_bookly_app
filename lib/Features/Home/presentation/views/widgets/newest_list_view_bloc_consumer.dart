import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/Features/Home/presentation/manager/newest_books_cubit/newest_books_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/newest_books_list_view_loading_indicator.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/newest_list_view.dart';
import 'package:bookly/core/errors/failure.dart';
import 'package:bookly/core/utils/functions/custom_snack_bar.dart';
import 'package:bookly/core/utils/styles.dart';
import 'package:bookly/core/widgets/custom_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewestListViewBlocConsumer extends StatefulWidget {
  const new({super.key});
  

  @override
  State<NewestListViewBlocConsumer> createState() => _NewestListViewBlocConsumerState();
}

class _NewestListViewBlocConsumerState extends State<NewestListViewBlocConsumer> {
  List<BookEntity> books=[];
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewestBooksCubit, NewestBooksState>(
      listener:(context, state) {
        if (state is NewestBooksSuccess) {
          books.addAll(state.books);
        }
        if (state is NewestBooksPaginationFailure) {
          customSnackBar(context, state.errorMessage);
        }
      },
      builder:(context, state){
        if(state is NewestBooksSuccess||state is NewestBooksPaginationLoading || state is NewestBooksPaginationFailure ){
          return NewestListView(books: books,);
        }
        else if(state is NewestBooksFailure){
          return CustomErrorWidget(errorMessage: state.errorMessage);
        }
        else{
          return const Center(
            child: NewestBooksListViewLoadingIndicator(),
          );
        }
      }
      );
  }
}