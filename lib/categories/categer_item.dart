import 'package:flutter/material.dart';
import 'package:news/app_them.dart';
import 'package:news/models/category_model.dart';

class CategoryItem extends StatelessWidget {
  CategoryModel category;
  int index;

  CategoryItem({required this.category, required this.index, super.key});

  @override
  Widget build(BuildContext context) {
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
