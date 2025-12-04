import 'package:bookly/Core/utils/app_router.dart';
import 'package:bookly/Core/utils/service_locator.dart';
import 'package:bookly/Features/Home/data/repos/home_repo_impl.dart';
import 'package:bookly/Features/Home/presentation/manager/featured_books_cubit/featured_book_cubit.dart';
import 'package:bookly/Features/Home/presentation/manager/newset_book_cubit/newset_book_cubit.dart';
import 'package:bookly/Features/favorite/presentation/manager/favorite_cubit/favorite_cubit.dart';
import 'package:bookly/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setupServiceLocator();
  runApp(BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              FeaturedBookCubit(getIt.get<HomeRepoImpl>())..fechFeaturedBooks(),
        ),
        BlocProvider(
          create: (context) =>
              NewsetBookCubit(getIt.get<HomeRepoImpl>())..fechNewsetBooks(),
        ),
        BlocProvider(create: (context) => FavoritesCubit()),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          textTheme: GoogleFonts.montserratTextTheme(
            ThemeData.dark().textTheme,
          ),
          scaffoldBackgroundColor: kPrimaryColor,
        ),
      ),
    );
  }
}
