import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news/app_them.dart';
import 'package:news/categer_item.dart';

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
      drawer: Drawer(),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Good Morning\nHere is Some News For You",
              style: textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) => CategoryItem(),
              separatorBuilder: (_, __) => SizedBox(height: 16),
              itemCount: 10,
            ),
          ),
        ],
      ),
    );
  }
}
