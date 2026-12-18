import 'package:bookly/Features/Home/presentation/views/widgets/newest_list_view.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/newest_list_view_bloc_consumer.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/newest_list_view_item.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/custom_app_bar.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/featured_books_list_view.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/featured_books_list_view_bloc_consumer.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/featured_list_view_item.dart';
import 'package:bookly/core/utils/styles.dart';
import 'package:flutter/material.dart';

class HomeViewBody extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              CustomAppBar(),
              FeaturedBooksListViewBlocConsumer(),
              SizedBox(height: 32),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),

                child: Text('Newest books', style: Styles.titleStyle18),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: NewestListViewBlocConsumer(),
          ),
        ),
      ],
    );
  }
}
