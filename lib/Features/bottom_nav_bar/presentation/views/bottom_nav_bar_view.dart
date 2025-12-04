import 'package:bookly/Features/Home/presentation/views/home_view.dart';
import 'package:bookly/Features/favorite/presentation/views/favorite_view.dart';
import 'package:bookly/constants.dart';
import 'package:flutter/material.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currentIndex = 0;

  List<IconData> icons = [Icons.home, Icons.favorite];
  List<String> labels = ['home', 'favorite',];

  List<Widget> pages = [
    HomeView(),
    FavoriteView(),];
   

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // ⭐ يخلي الـ body ممتد تحت البار
      backgroundColor: kPrimaryColor,

      body: pages[currentIndex],

      /// ---------------- BOTTOM NAV BAR FLOATING ----------------
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 25),
        child: Container(
          height: 70,
          margin: const EdgeInsets.symmetric(horizontal: 60),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(
              0.2,
            ), // ✨ شفاف قريب من Liquid Glass
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 2,
                offset: Offset(0, 2),
              ),
            ],
          ),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(icons.length, (index) {
              bool selected = currentIndex == index;

              return GestureDetector(
                onTap: () => setState(() => currentIndex = index),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icons[index],
                      size: selected ? 32 : 26,
                      color: selected ? Colors.red : Colors.white,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      labels[index],
                      style: TextStyle(
                        color: selected ? Colors.red : Colors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
