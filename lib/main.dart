import 'package:bookly/Features/Home/data/repos/home_repo_imp.dart';
import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/Features/Home/domain/use_cases/fetch_featured_books_use_case.dart';
import 'package:bookly/Features/Home/domain/use_cases/fetch_newest_bools_use_case.dart';
import 'package:bookly/Features/Home/presentation/manager/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookly/Features/Home/presentation/manager/newest_books_cubit/newest_books_cubit.dart';
import 'package:bookly/Features/presentation/views/splash_view.dart';
import 'package:bookly/constants.dart';
import 'package:bookly/core/utils/app_router.dart';
import 'package:bookly/core/utils/functions/setup_service_locator.dart';
import 'package:bookly/core/utils/functions/simple_bloc_observer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async{
   await Hive.initFlutter();
  Hive.registerAdapter(BookEntityAdapter());
  await Hive.openBox<BookEntity>(kFeaturedBox);
  await Hive.openBox<BookEntity>(kNewestBox);
  await Hive.openBox<BookEntity>(kSimilarBox);
  //To clear hive's box from the cached data
  //await Hive.box<BookEntity>(kFeaturedBox).clear();
  //await Hive.box<BookEntity>(kNewestBox).clear();
  setupServiceLocator();
  Bloc.observer = SimpleBlocObserver();
  runApp(const BooklyApp());
 
}

class BooklyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers:[
        BlocProvider(
          create: (context){
            return FeaturedBooksCubit(FetchFeaturedBooksUseCase(getIt.get<HomeRepoImp>())
            )..fetchFeaturedBooks();
          },
        ),
        BlocProvider(
          create: (context){
            return NewestBooksCubit(FetchNewestBooksUseCase(getIt.get<HomeRepoImp>()))..fetchNewestBooks();
          },
        )
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: kPrimaryColor,
          textTheme: GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme),
        ),
      ),
    );
  }
}
