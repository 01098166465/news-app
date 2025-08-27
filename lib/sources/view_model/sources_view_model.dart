import 'package:flutter/material.dart';
import 'package:news/shared/wigets/service_locator.dart';

import 'package:news/sources/data/models/source.dart';
import 'package:news/sources/data/repositories/sources_repository.dart';

class SourcesViewModel with ChangeNotifier {
  late SourcesRepository repository;

  SourcesViewModel() {
    repository = SourcesRepository(ServiceLocator.sourceDataSource);
  }
  List<Source> sources = [];
  String? errorMassage;
  bool isLoading = false;

  Future<void> getSources(String categoryId) async {
    isLoading = true;

    try {
      sources = await repository.getSources(categoryId);
    } catch (error) {
      errorMassage = error.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}
