import 'package:bookly/Features/Home/presentation/manager/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/similar_books_list_view.dart';
import 'package:bookly/core/widgets/custom_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimilarBooksListViewBlocConsumer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SimilarBooksCubit, SimilarBooksState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        if(state is SimilarBooksSuccess){
          return SimilarBooksListView(books: state.books,);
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