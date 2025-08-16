import 'package:flutter/material.dart';
import 'package:news/drawer/home_drawer.dart';
import 'package:news/models/category_model.dart';

class NewsDetailsScreen extends StatefulWidget {
  static const String routeName = "/news-details";

  @override
  State<NewsDetailsScreen> createState() => _NewsDetailsScreenState();
}

class _NewsDetailsScreenState extends State<NewsDetailsScreen> {
  CategoryModel? selectedCategory;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Image.asset(
        "assets/images/sports.png",
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.fill,
      ),
      drawer: HomeDrawer(onGoToHomeClicked: resetSelectedCategory),
    );
  }

  void resetSelectedCategory() {
    if (selectedCategory == null) return;
    setState(() {
      selectedCategory = null;
    });
  }
}
