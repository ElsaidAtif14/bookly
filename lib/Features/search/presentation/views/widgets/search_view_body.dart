import 'package:bookly/Core/utils/app_styles.dart';
import 'package:bookly/Features/search/presentation/views/widgets/custom_search_row.dart';
import 'package:bookly/Features/search/presentation/views/widgets/search_list_view.dart';
import 'package:flutter/material.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomSearchRow(),

        Padding(
          padding: const EdgeInsets.only(left: 26, bottom: 16),
          child: Text('Search Result', style: Styles.textStyle18),
        ),
        Expanded(child: SearchListView()),
      ],
    );
  }
}
