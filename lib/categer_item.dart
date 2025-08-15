import 'package:flutter/material.dart';
import 'package:news/app_them.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Size size = MediaQuery.of(context).size;
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: AppTheme.gray,
            ),
            child: Image.asset(
              "assets/images/sports.png",
              height: size.height * 0.25,
              width: double.infinity,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            bottom: 16,

            right: 16,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: AppTheme.gray,
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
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
        ],
      ),
    );
  }
}
