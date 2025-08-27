import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:news/categories/view/widgets/categories_view.dart';
import 'package:news/home/view/search/search_screen.dart';
import 'package:news/home/view/widgets/home_drawer.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/news/view/widgets/news_view.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:news/shared/app_them.dart';
import 'package:news/categories/data/models/category_model.dart';

import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CategoryModel? selectedCategory;

  @override
  Widget build(BuildContext context) {
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: themingProvider.isDark ? AppTheme.black : AppTheme.white,
      appBar: AppBar(
        backgroundColor: themingProvider.isDark
            ? AppTheme.black
            : AppTheme.white,
        title: Text(
          selectedCategory == null
              ? AppLocalizations.of(context)!.home
              : selectedCategory!.getTranslatedName(context),
          style: textTheme.bodyLarge!.copyWith(
            color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
          ),
        ),

        iconTheme: IconThemeData(
          color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
        ),
        actions: [
          IconButton(
            icon: SvgPicture.asset(
              'assets/icons/Search.svg',
              color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
              height: 26,
              width: 26,
            ),
            onPressed: () => selectedCategory == null
                ? Fluttertoast.showToast(
                    msg: AppLocalizations.of(context)!.toast,
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.TOP,
                    timeInSecForIosWeb: 1,
                    backgroundColor: Colors.red,
                    textColor: Colors.white,
                    fontSize: 16.0,
                  )
                : Navigator.of(context).pushNamed(SearchScreen.routeName),
          ),
        ],
      ),
      drawer: HomeDrawer(onGoToHomeClicked: resetSelectedCategory),

      body: selectedCategory == null
          ? CategoriesView(onCategorySelected: onCategorySelected)
          : NewsView(categoryId: selectedCategory!.id),
    );
  }

  void onCategorySelected(CategoryModel category) {
    setState(() {
      selectedCategory = category;
    });
  }

  void resetSelectedCategory() {
    if (selectedCategory == null) return;
    setState(() {
      selectedCategory = null;
    });
  }
}
