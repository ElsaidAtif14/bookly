import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/books_details_sections.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/similer_books_sections.dart';
import 'package:flutter/material.dart';

class BookdetailsViewBody extends StatelessWidget {
  const BookdetailsViewBody({super.key, required this.bookModel});
final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                
                BookDetailsSection(bookModel: bookModel,),
                Expanded(child: const SizedBox(height: 40)),
                SimilerBooksSection(),
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
