import 'package:flutter/material.dart';
import 'package:news/categories/categer_item.dart';
import 'package:news/models/category_model.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:provider/provider.dart';

class CategoriesView extends StatelessWidget {
  void Function(CategoryModel) onCategorySelected;

  CategoriesView({required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            "Good Morning\nHere is Some News For You",
            style: textTheme.titleLarge!.copyWith(
              color: themingProvider.isDark ? Colors.white : Colors.black,
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (_, index) => GestureDetector(
              onTap: () {
                onCategorySelected(CategoryModel.categories[index]);
              },
              child: CategoryItem(
                category: CategoryModel.categories[index],
                index: index,
              ),
            ),
            separatorBuilder: (_, __) => SizedBox(height: 16),
            itemCount: CategoryModel.categories.length,
          ),
        ),
      ],
    );
  }
}
