import 'package:bookly/Core/Widgets/custom_error_widget.dart';
import 'package:bookly/Core/Widgets/custom_loading.dart';
import 'package:bookly/Core/utils/app_assets.dart';
import 'package:bookly/Core/utils/app_router.dart';
import 'package:bookly/Features/Home/presentation/manager/similar_book_cubit/similer_book_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SimilerBooksListView extends StatelessWidget {
  const SimilerBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilerBookCubit, SimilerBookState>(
      builder: (context, state) {
        if (state is SimilarBooksFailure) {
          return CustomErrorWidget(errMessage: state.errMessage);
        }
        if (state is SimilarBooksSuccess) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.18,
            child: ListView.builder(
              itemCount: state.books.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    GoRouter.of(context).push(
                      AppRouter.kBookDetailView,
                      extra: state.books[index],
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: CustomBookImage(
                      imgurl:
                          state.books[index].volumeInfo.imageLinks?.thumbnail ??
                          '',
                    ),
                  ),
                );
              },
            ),
          );
        } else if (state is SimilarBooksLoading) {
          return CustomLoading(loadingImagePath: AssetsData.loadingImage);
        } else {
          return SizedBox();
        }
      },
    );
  }
}
