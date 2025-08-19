import 'package:flutter/material.dart';

import 'package:news/news/news_item.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:news/search/search_text_form.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  static const String routeName = "/search-screen";

  @override
  Widget build(BuildContext context) {
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);
    return Scaffold(
      backgroundColor: themingProvider.isDark ? Colors.black : Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(padding: const EdgeInsets.all(16), child: SearchTextForm()),
            /* Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (context, index) => NewsItem(newsList[index]),
                separatorBuilder: (_, __) => SizedBox(height: 16),
                itemCount: 10,
              ),
            ),*/
          ],
        ),
      ),
    );
  }
}
