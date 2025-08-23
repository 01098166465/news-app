import 'package:flutter/material.dart';
import 'package:news/shared/app_them.dart';
import 'package:news/categories/data/models/category_model.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:provider/provider.dart';

class CategoryItem extends StatelessWidget {
  CategoryModel category;
  int index;

  CategoryItem({required this.category, required this.index, super.key});

  @override
  Widget build(BuildContext context) {
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);
    TextTheme textTheme = Theme.of(context).textTheme;
    Size size = MediaQuery.of(context).size;
    return Container(
      padding: EdgeInsets.all(10),
      width: double.infinity,
      height: size.height * 0.25,
      alignment: index % 2 == 0 ? Alignment.bottomRight : Alignment.bottomLeft,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/${category.imageName}.png"),
          fit: BoxFit.fill,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
          width: 1,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: AppTheme.gray,
        ),
        child: Directionality(
          textDirection: index % 2 == 0 ? TextDirection.ltr : TextDirection.rtl,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text("View All", style: textTheme.titleLarge),
              ),
              CircleAvatar(
                radius: 25,
                backgroundColor: AppTheme.white,
                child: Icon(Icons.arrow_forward_ios, color: AppTheme.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
