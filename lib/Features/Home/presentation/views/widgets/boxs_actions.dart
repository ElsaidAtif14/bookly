import 'package:bookly/Core/Widgets/custom_button.dart';
import 'package:bookly/Core/utils/function/launch_url.dart';
import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';
import 'package:flutter/material.dart';

class BoxsActions extends StatelessWidget {
  const BoxsActions({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          CustomButton(
            backgroundColor: Colors.white,
            textColor: Colors.black,
            text: 'Free',
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              bottomLeft: Radius.circular(16),
            ),
          ),
          CustomButton(
            onPressed: () {
             customlaunchUrl(context, bookModel.volumeInfo.previewLink);
            //  GoRouter.of(context).push(AppRouter.kWebViewPage,extra: bookModel.volumeInfo.previewLink);
            },
            backgroundColor: Color(0xffEF8262),
            textColor: Colors.white,
            text: getText(bookModel),
            fontSize: 16,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
        ],
      ),
    );
  }

  String getText(BookModel bookModel) {
    if (bookModel.volumeInfo.previewLink == null) {
      return 'Not Avaliable';
    } else {
      return 'Preview';
    }
  }
}
