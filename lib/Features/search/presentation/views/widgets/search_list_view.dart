import 'package:bookly/Core/Widgets/custom_error_widget.dart';
import 'package:bookly/Core/Widgets/custom_loading.dart';
import 'package:bookly/Core/utils/app_assets.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/books_list_view_item.dart';
import 'package:bookly/Features/search/presentation/manager/search_book_cubit/search_book_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchListView extends StatelessWidget {
  const SearchListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBookCubit, SearchBookState>(
      builder: (context, state) {
        if (state is SearchBookFailure) {
          return CustomErrorWidget(errMessage: state.errMassage);
        } else if (state is SearchBookSuccess) {
          return ListView.separated(
            itemCount: state.books.length,
            itemBuilder: (BuildContext context, int index) {
              // return BooksListViewItem();
              return BooksListViewItem(bookModel: state.books[index]);
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(height: 20);
            },
          );
        } else if (state is SearchBookInitial) {
          return Center(child: Text('Start search now '));
        } else {
          return CustomLoading(loadingImagePath: AssetsData.loadingImage,);
        }
      },
    );
  }
}
