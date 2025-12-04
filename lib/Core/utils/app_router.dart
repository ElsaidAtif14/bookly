import 'package:bookly/Core/utils/service_locator.dart';
import 'package:bookly/Features/Home/data/Models/book_model/book_model.dart';
import 'package:bookly/Features/Home/data/repos/home_repo_impl.dart';
import 'package:bookly/Features/Home/presentation/manager/similar_book_cubit/similer_book_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/book_details_view.dart';
import 'package:bookly/Features/Home/presentation/views/home_view.dart';
import 'package:bookly/Features/Splash/presentation/views/splash_view.dart';
import 'package:bookly/Features/bottom_nav_bar/presentation/views/bottom_nav_bar_view.dart';
import 'package:bookly/Features/search/data/repos/search_reop_impl.dart';
import 'package:bookly/Features/search/presentation/manager/search_book_cubit/search_book_cubit.dart';
import 'package:bookly/Features/search/presentation/views/search_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const kHomeView = '/homeview';
  static const kBookDetailView = '/BookDetailView';
  static const kSearchView = '/SearchView';
  static const kbottomNavBar = '/bottomnavbar';
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => SplashView()),
      GoRoute(path: kbottomNavBar, builder: (context, state) => BottomNavBar()),
      GoRoute(path: kHomeView, builder: (context, state) => HomeView()),
      GoRoute(
        path: kSearchView,
        builder: (context, state) => BlocProvider(
          create: (context) => SearchBookCubit(getIt.get<SearchRepoImpl>()),
          child: SearchView(),
        ),
      ),
      GoRoute(
        path: kBookDetailView,
        builder: (context, state) => BlocProvider(
          create: (context) => SimilerBookCubit(getIt.get<HomeRepoImpl>()),
          child: BookDetailsView(bookModel: state.extra as BookModel),
        ),
      ),
    ],
  );
}
