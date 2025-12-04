import 'package:bookly/Core/Widgets/custom_error_widget.dart';
import 'package:bookly/Core/Widgets/custom_loading.dart';
import 'package:bookly/Core/utils/app_assets.dart';
import 'package:bookly/Core/utils/app_router.dart';
import 'package:bookly/Features/Home/presentation/manager/featured_books_cubit/featured_book_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class FeatureBooksListView extends StatelessWidget {
  const FeatureBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBookCubit, FeaturedBookState>(
      builder: (context, state) {
        if (state is FeaturedBookLoading) {
          return CustomLoading(loadingImagePath: AssetsData.loadingImage);
        } else if (state is FeaturedBookSuccess) {
          return Padding(
            padding: const EdgeInsets.only(left: 16),
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.2,
              child: ListView.builder(
                itemCount: state.books.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: GestureDetector(
                      onTap: () {
                        GoRouter.of(context).push(
                          AppRouter.kBookDetailView,
                          extra: state.books[index],
                        );
                      },
                      child: CustomBookImage(
                        imgurl:
                            state
                                .books[index]
                                .volumeInfo
                                .imageLinks
                                ?.thumbnail ??
                            '',
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        } else if (state is FeaturedBookFailure) {
          return CustomErrorWidget(errMessage: state.errMassage);
        } else {
          return SizedBox();
        }
      },
    );
  }
}
