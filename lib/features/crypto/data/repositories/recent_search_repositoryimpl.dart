import 'package:crypto_app/features/crypto/data/datasource/recent_search_datasource.dart';
import 'package:crypto_app/features/crypto/domain/repositories/recent_search_repository.dart';

class RecentSearchRepositoryImpl implements RecentSearchRepository {
  final RecentSearchLocalDataSource local;

  RecentSearchRepositoryImpl(this.local);

  @override
  Future<List<String>> getRecent() => local.getSearches();

  @override
  Future<void> add(String query) => local.saveSearch(query);
}
