import 'package:bookly/Core/utils/app_router.dart';
import 'package:bookly/Core/utils/app_styles.dart';
import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/book_rating.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BooksListViewItem extends StatelessWidget {
  const BooksListViewItem({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(AppRouter.kBookDetailView,extra: bookModel);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 26),
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.14,
          child: Row(
            children: [
              CustomBookImage(
                imgurl: bookModel.volumeInfo.imageLinks?.thumbnail??'',
              ),
              const SizedBox(width: 30),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * .5,
                      child: Text(
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        bookModel.volumeInfo.title!,
                        style: Styles.textStyle20,
                      ),
                    ),
                    const SizedBox(height: 3),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * .3,
                      child: Text(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        bookModel.volumeInfo.authors?[0] ?? '',
                        style: Styles.textStyle14,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Text(
                          'Free €',
                          style: Styles.textStyle18.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        BookRating(rating: (bookModel.volumeInfo.averageRating??0).toInt(), count: bookModel.volumeInfo.ratingsCount??0.toInt()),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
