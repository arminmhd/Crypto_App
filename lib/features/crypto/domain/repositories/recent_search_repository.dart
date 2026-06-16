abstract class RecentSearchRepository {
  Future<List<String>> getRecent();
  Future<void> add(String query);
}
