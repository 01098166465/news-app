import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news/shared/api_constants.dart';
import 'package:news/news/data/models/news_response.dart';

class APIService {
  static Future<NewsResponse> getEveryThingArticles(String searchValue) async {
    Uri uri = Uri.https(APIConstants.baseURL, APIConstants.searchEndpoint, {
      'apiKey': APIConstants.apiKey,
      'q': searchValue,
      'sortBy': 'publishedAt',
    });
    http.Response response = await http.get(uri);
    Map<String, dynamic> json = jsonDecode(response.body);
    return NewsResponse.fromJson(json);
  }
}
