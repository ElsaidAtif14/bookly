import 'package:bookly/Core/utils/app_styles.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/similer_box_list_view.dart';
import 'package:flutter/material.dart';

class SimilerBooksSection extends StatelessWidget {
  const SimilerBooksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'You can also like',
          style: Styles.textStyle16.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 16),
        SimilerBooksListView(),
      ],
    );
  }
}
