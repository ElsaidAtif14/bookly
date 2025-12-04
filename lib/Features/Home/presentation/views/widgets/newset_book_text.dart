import 'package:bookly/Core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class NewsetBookText extends StatelessWidget {
  const NewsetBookText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 26),
      child: Text('Newset Books', style: Styles.textStyle18),
    );
  }
}
