import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/Features/Home/presentation/manager/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookly/Features/Home/presentation/manager/newest_books_cubit/newest_books_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/featured_books_list_view.dart';
import 'package:bookly/core/errors/failure.dart';
import 'package:bookly/core/widgets/custom_error_widget.dart';
import 'package:bookly/core/widgets/custom_loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeaturedBooksListViewBlocBuilder extends StatefulWidget {
  const new({super.key});

  @override
  State<FeaturedBooksListViewBlocBuilder> createState() => _FeaturedBooksListViewBlocBuilderState();
}

class _FeaturedBooksListViewBlocBuilderState extends State<FeaturedBooksListViewBlocBuilder> {

  List<BookEntity> books = [];
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FeaturedBooksCubit,FeaturedBooksState>
    (
      listener: (context, state) {
        if(state is FeaturedBooksSuccess){
          books.addAll(state.books);
        }
      },
      builder: (context, state){
      if(state is FeaturedBooksSuccess || state is FeaturedBooksPaginationLoading){
        return FeaturedBooksListView(books: books,);
      }
      else if(state is FeaturedBooksFailure){
        return CustomErrorWidget(errorMessage: state.errorMessage);
      }
      else{
        return CustomLoadingIndicator();
      }
    },);
  }
}