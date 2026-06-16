import 'package:crypto_app/features/crypto/domain/repositories/recent_search_repository.dart';

class GetRecentSearches {
  final RecentSearchRepository repo;

  GetRecentSearches(this.repo);

  Future<List<String>> call() => repo.getRecent();
}

class AddRecentSearch {
  final RecentSearchRepository repo;

  AddRecentSearch(this.repo);

  Future<void> call(String query) => repo.add(query);
}
