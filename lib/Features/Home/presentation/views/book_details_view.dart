import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';
import 'package:bookly/Features/Home/presentation/manager/similar_book_cubit/similer_book_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/book_details_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookDetailsView extends StatefulWidget {
  const BookDetailsView({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  State<BookDetailsView> createState() => _BookDetailsViewState();
}

class _BookDetailsViewState extends State<BookDetailsView> {
@override
void initState() {
  super.initState();

  WidgetsBinding.instance.addPostFrameCallback((_) {
    final category = widget.bookModel.volumeInfo.categories;

    if (category != null && category.isNotEmpty) {
      context
          .read<SimilerBookCubit>()
          .fechsimilarBooks( category.first);
    }
  
  });
}


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(body: BookdetailsViewBody(bookModel: widget.bookModel)),
    );
  }
}
