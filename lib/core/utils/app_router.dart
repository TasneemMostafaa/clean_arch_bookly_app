import 'package:bookly/Features/Home/data/repos/home_repo_imp.dart';
import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/Features/Home/domain/use_cases/fetch_similar_books_use_case.dart';
import 'package:bookly/Features/Home/presentation/manager/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/book_details_view.dart';
import 'package:bookly/Features/Home/presentation/views/home_view.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/book_details_view_body.dart';
import 'package:bookly/Features/Search/presentation/views/search_view.dart';
import 'package:bookly/Features/presentation/views/splash_view.dart';
import 'package:bookly/core/utils/functions/setup_service_locator.dart' show getIt;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const kHomeView = '/homeView';
  static const kBookDetailsView = '/bookDetailsView';
  static const kSearchView = '/searchView';
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashView()),

      GoRoute(path: kHomeView, builder: (context, state) => const HomeView()),

      GoRoute(
        path: kBookDetailsView,
        builder: (context, state) => BlocProvider(
          create: (context) => SimilarBooksCubit(FetchSimilarBooksUseCase(getIt.get<HomeRepoImp>())),
          child: BookDetailsView(book: state.extra as BookEntity,),
        ),
      ),
      GoRoute(
        path: kSearchView,
        builder: (context, state) => const SearchView(),
      ),
    ],
  );
}
