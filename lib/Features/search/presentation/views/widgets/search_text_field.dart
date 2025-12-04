import 'package:bookly/Core/utils/app_styles.dart';
import 'package:bookly/constants.dart';
import 'package:flutter/material.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({
    super.key,
    this.onSubmitted,
    this.controller,
    this.onPressed,
  });
  final void Function(String)? onSubmitted;
  final TextEditingController? controller;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextField(
        controller: controller,
        onSubmitted: onSubmitted,
        decoration: InputDecoration(
          fillColor: kPrimaryColor,
          filled: true,
          hintText: 'Search your Book',
          hintStyle: Styles.textStyle20,
          suffixIcon: IconButton(
            onPressed: onPressed,
            icon: Icon(Icons.search),
          ),
          enabledBorder: outlineInputBorder(),
          focusedBorder: outlineInputBorder(),
        ),
      ),
    );
  }
}

OutlineInputBorder outlineInputBorder() {
  return OutlineInputBorder(
    borderSide: BorderSide(
      color: Colors.white
    ),
    borderRadius: BorderRadius.circular(26));
}
