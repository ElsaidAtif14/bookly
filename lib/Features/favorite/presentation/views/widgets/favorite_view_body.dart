import 'package:bookly/Core/utils/app_styles.dart';
import 'package:bookly/Features/favorite/presentation/views/widgets/favorite_book_list_view.dart';
import 'package:flutter/material.dart';

class FavoriteViewBody extends StatelessWidget {
  const FavoriteViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 14),
        child: Column(
          children: [
            Text('favorite Books',style: Styles.textStyle20,),
            SizedBox(height: 10,),
            FavoriteBookListView(),
          ],
        ),
      ),
    );
  }
}
