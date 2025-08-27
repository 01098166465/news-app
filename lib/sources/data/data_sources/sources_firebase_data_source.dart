import 'package:news/sources/data/data_sources/source_data_source.dart';
import 'package:news/sources/data/models/source.dart';

class SourcesFirebaseDataSource extends SourceDataSource {
  @override
  Future<List<Source>> getSources(String categoryId) async {
    return [];
  }
}
