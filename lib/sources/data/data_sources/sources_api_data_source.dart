import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:news/shared/api_constants.dart';
import 'package:news/sources/data/data_sources/source_data_source.dart';
import 'package:news/sources/data/models/source.dart';
import 'package:news/sources/data/models/sources_response.dart';

class SourcesAPIDataSource implements SourceDataSource {
  @override
  Future<List<Source>> getSources(String categoryId) async {
    Uri uri = Uri.https(APIConstants.baseURL, APIConstants.sourcesEndpoint, {
      'apiKey': APIConstants.apiKey,
      'category': categoryId,
    });
    http.Response response = await http.get(uri);
    Map<String, dynamic> json = jsonDecode(response.body);
    SourcesResponse sourcesResponse = SourcesResponse.fromJson(json);
    if (sourcesResponse.status == "ok" && sourcesResponse.sources != null) {
      return sourcesResponse.sources!;
    } else {
      throw Exception("failed to get sources");
    }
  }
}
