import 'package:flutter/material.dart';
import 'package:news/news/data/data_sources/news_data_source.dart';
import 'package:news/news/data/models/news.dart';
import 'package:news/news/data/models/news_response.dart';

class NewsViewModel with ChangeNotifier {
  NewsDataSource dataSource = NewsDataSource();
  List<News> newsList = [];
  bool isLoading = false;
  String? errorMassage;
  Future<void> getNews(String sourceId) async {
    isLoading = true;
    try {
      NewsResponse response = await dataSource.getNews(sourceId);
      if (response.status == "ok" && response.newsList != null) {
        newsList = response.newsList!;
      } else {
        errorMassage = "failed to get news";
      }
    } catch (errors) {
      errorMassage = errors.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
