import 'package:bookly/Core/utils/app_assets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

class CustomCursolSliders extends StatefulWidget {
  const CustomCursolSliders({super.key});

  @override
  State<CustomCursolSliders> createState() => _CustomCursolSlidersState();
}

class _CustomCursolSlidersState extends State<CustomCursolSliders> {
  List<String> images = [AssetsData.cs1, AssetsData.cs2, AssetsData.cs3];
  CarouselSliderController carouselController = CarouselSliderController();
  double curruntindex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          carouselController: carouselController,
          items: List.generate(images.length, (index) {
            return Builder(
              builder: (BuildContext context) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 10,
                  ),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      image: DecorationImage(
                        image: AssetImage(images[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            );
          }).toList(),
          options: CarouselOptions(
            onPageChanged: (index, reason) {
              setState(() {
                curruntindex = index.toDouble();
              });
            },
            autoPlay: true,
            height: MediaQuery.of(context).size.height * 0.22,
            viewportFraction: 1,
          ),
        ),
        SizedBox(height: 10),
        DotsIndicator(
          onTap: (position) {
            carouselController.animateToPage(position);
          },
          decorator: DotsDecorator(
            activeColor: Colors.red,
            size: const Size.square(9.0),
            activeSize: const Size(18.0, 9.0),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
          ),
          position: curruntindex,
          dotsCount: images.length,
        ),
      ],
    );
  }
}
