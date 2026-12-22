import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/book_rating.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/books_action.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/featured_list_view_item.dart';
import 'package:bookly/core/utils/styles.dart';
import 'package:flutter/material.dart';

class BookDetailsSection extends StatelessWidget {
  const new({super.key, required this.book});
  final BookEntity book;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * .22),
          child: FeaturedListViewItem(image: book.image??'',),
        ),
        const SizedBox(height: 25),
        Text(book.title, style: Styles.titleStyle20, textAlign: TextAlign.center),
        const SizedBox(height: 4),
        Opacity(
          opacity: .7,
          child: Text(
            book.authorName??'',
            style: Styles.titleStyle16.copyWith(
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 8),
        BookRating(mainAxisAlignment: MainAxisAlignment.center, rating:book.rating??5 ,),
        const SizedBox(height: 30),
        BooksAction(book:book),
      ],
    );
  }
}
