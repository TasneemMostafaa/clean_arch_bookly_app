import 'package:bookly/Features/Home/domain/entities/book_entity.dart';
import 'package:bookly/core/utils/functions/launch_custom_error.dart';
import 'package:bookly/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class BooksAction extends StatelessWidget {
  const new({super.key, required this.book});
  final BookEntity book;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Row(
        children: [
          Expanded(
            child: CustomButton(
              
              text: "Buy",
              textColor: Colors.black,
              backgroundColor: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ), onPressed: () {  },
            ),
          ),
          Expanded(
            child: CustomButton(
              onPressed:(){
                launchCustomUrl(context, book.previewLink);
              },
              text: getText(book),
              textColor: Colors.white,
              backgroundColor: Color(0xffEF8262),
              fontSize: 14,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String getText(BookEntity book){
    if(book.previewLink == null){
      return "Not Available";
    }
    else{
      return "Preview";
    }
  }
}
