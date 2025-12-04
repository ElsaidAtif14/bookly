
import 'package:bookly/Core/utils/app_styles.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/books_list_view_item.dart';
import 'package:bookly/Features/favorite/presentation/manager/favorite_cubit/favorite_cubit.dart';
import 'package:bookly/Features/favorite/presentation/manager/favorite_cubit/favorite_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteBookListView extends StatelessWidget {
  const FavoriteBookListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<FavoritesCubit,FavoritesState>(
        builder: (context,state){
          if(state is FavoritesUpdated){
            return ListView.separated(
              itemCount: state.favorites.length,
              itemBuilder: (context,index){
                return BooksListViewItem(bookModel: state.favorites[index],);
              },
              separatorBuilder: (context, index) => SizedBox(height: 14,),
            );
          } else {
            return Center(child: Text('No favorites found',style: Styles.textStyle18,),);
          }
        },
      ),
    );
  }
}