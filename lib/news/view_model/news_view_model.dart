import 'package:flutter/material.dart';

import 'package:news/news/data/models/news.dart';
import 'package:news/news/data/repositories/news_repository.dart';
import 'package:news/shared/wigets/service_locator.dart';

class NewsViewModel with ChangeNotifier {
  late NewsRepository repository;
  NewsViewModel() {
    repository = NewsRepository(ServiceLocator.newsDataSource);
  }
  List<News> newsList = [];
  bool isLoading = false;
  String? errorMassage;
  Future<void> getNews(String sourceId) async {
    isLoading = true;
    try {
      newsList = await repository.getNews(sourceId);
    } catch (errors) {
      errorMassage = errors.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
