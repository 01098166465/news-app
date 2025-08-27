import 'package:flutter/material.dart';
import 'package:news/l10n/app_localizations.dart';

class CategoryModel {
  String id;
  String imageName;

  CategoryModel({required this.id, required this.imageName});

  String getTranslatedName(BuildContext context) {
    switch (id) {
      case 'general':
        return AppLocalizations.of(context)!.category_general;
      case 'business':
        return AppLocalizations.of(context)!.category_business;
      case 'sports':
        return AppLocalizations.of(context)!.category_sports;
      case 'health':
        return AppLocalizations.of(context)!.category_health;
      case 'science':
        return AppLocalizations.of(context)!.category_science;
      case 'technology':
        return AppLocalizations.of(context)!.category_technology;
      case 'entertainment':
        return AppLocalizations.of(context)!.category_entertainment;
      default:
        return id;
    }
  }

  static List<CategoryModel> categories = [
    CategoryModel(id: 'general', imageName: 'general'),
    CategoryModel(id: 'business', imageName: 'business'),
    CategoryModel(id: 'sports', imageName: 'sports'),
    CategoryModel(id: 'health', imageName: 'health'),
    CategoryModel(id: 'science', imageName: 'science'),
    CategoryModel(id: 'technology', imageName: 'technology'),
    CategoryModel(id: 'entertainment', imageName: 'entertainment'),
  ];
}
