import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news/app_them.dart';

import 'package:news/categories/categories_view.dart';
import 'package:news/news/news_view.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '/home';

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Home', style: textTheme.bodyLarge),
        actions: [
          IconButton(
            icon: SvgPicture.asset(
              'assets/icons/Search.svg',
              color: AppTheme.black,
              height: 26,
              width: 26,
            ),
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(backgroundColor: AppTheme.black),

      body: NewsView(),
    );
  }
}
