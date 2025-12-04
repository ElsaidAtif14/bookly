import 'package:bookly/Features/search/presentation/manager/search_book_cubit/search_book_cubit.dart';
import 'package:bookly/Features/search/presentation/views/widgets/search_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CustomSearchRow extends StatefulWidget {
  const CustomSearchRow({super.key});

  @override
  State<CustomSearchRow> createState() => _CustomSearchRowState();
}

class _CustomSearchRowState extends State<CustomSearchRow> {
  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              GoRouter.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_ios),
          ),
          SearchTextField(
            controller: controller,
            onPressed: () {
              BlocProvider.of<SearchBookCubit>(
                context,
              ).featchSearchedBook(controller.text);
            },
            onSubmitted: (p0) {
              BlocProvider.of<SearchBookCubit>(context).featchSearchedBook(p0);
            },
          ),
        ],
      ),
    );
  }
}
