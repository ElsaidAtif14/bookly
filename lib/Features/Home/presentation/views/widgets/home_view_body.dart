import 'package:bookly/Features/Home/presentation/manager/featured_books_cubit/featured_book_cubit.dart';
import 'package:bookly/Features/Home/presentation/manager/newset_book_cubit/newset_book_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/best_seller_list_view.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/custom_cursol_sliders.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/newset_book_text.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/custom_app_bar.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/feature_books_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () {
        return refresh(context);
      },
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                CustomAppBar(),
                CustomCursolSliders(),
                SizedBox(height: 10),
                FeatureBooksListView(),
                SizedBox(height: 30),
                NewsetBookText(),
                
              ],
            ),
          ),
          SliverFillRemaining(child: BestSellerListView()),
        ],
      ),
    );
  }

  Future<void> refresh(context) {
    return Future.wait([
      BlocProvider.of<FeaturedBookCubit>(context).fechFeaturedBooks(),
      BlocProvider.of<NewsetBookCubit>(context).fechNewsetBooks(),
    ]);
  }
}
