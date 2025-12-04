import 'package:flutter/material.dart';

class CustomLoading extends StatelessWidget {
  const CustomLoading({super.key, required this.loadingImagePath});
  final String loadingImagePath ;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(loadingImagePath),
    );
  }
}