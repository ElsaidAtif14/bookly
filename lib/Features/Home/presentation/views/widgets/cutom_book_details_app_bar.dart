import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';
import 'package:bookly/Features/favorite/presentation/manager/favorite_cubit/favorite_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CustomBookDetailsAppBar extends StatefulWidget {
  const CustomBookDetailsAppBar({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  State<CustomBookDetailsAppBar> createState() => _CustomBookDetailsAppBarState();
}

class _CustomBookDetailsAppBarState extends State<CustomBookDetailsAppBar> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon: Icon(Icons.close),
        ),
        IconButton(
          onPressed: () {
            BlocProvider.of<FavoritesCubit>(context).toggleFavorite(widget.bookModel);
            setState(() {
              
            });
          },
          icon: Icon(
            Icons.favorite,
            color:
                BlocProvider.of<FavoritesCubit>(context).isFavorite(widget.bookModel)
                ? Colors.red
                : Colors.white,
          ),
        ),
      ],
    );
  }
}
