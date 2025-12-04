import 'package:bookly/Core/Widgets/custom_error_widget.dart';
import 'package:bookly/Core/Widgets/custom_loading.dart';
import 'package:bookly/Core/utils/app_assets.dart';
import 'package:bookly/Features/Home/presentation/manager/newset_book_cubit/newset_book_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/books_list_view_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BestSellerListView extends StatelessWidget {
  const BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsetBookCubit, NewsetBookState>(
      builder: (context, state) {
        if (state is NewsetBookFailure) {
          return CustomErrorWidget(errMessage: state.errMassage);
        }
        if (state is NewsetBookSuccess) {
          return ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: state.books.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: BooksListViewItem(bookModel: state.books[index],),
              );
            },
           
          );
        }
        else if (state is NewsetBookLoading) {
          return CustomLoading(loadingImagePath: AssetsData.loadingImage,);
        }
        else{
          return SizedBox();
        }
      },
    );
  }
}
