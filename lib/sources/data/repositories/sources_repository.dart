import 'package:news/sources/data/data_sources/source_data_source.dart';

import 'package:news/sources/data/models/source.dart';

class SourcesRepository {
  SourceDataSource dataSource;
  SourcesRepository(this.dataSource);

  Future<List<Source>> getSources(String categoryId) {
    return dataSource.getSources(categoryId);
  }
}
