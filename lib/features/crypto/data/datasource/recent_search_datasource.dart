import 'package:shared_preferences/shared_preferences.dart';

class RecentSearchLocalDataSource {
  static const key = "recent_searches";

  Future<List<String>> getSearches() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getStringList(key) ?? [];
  }

  Future<void> saveSearch(String query) async {
    final pref = await SharedPreferences.getInstance();

    final list = pref.getStringList(key) ?? [];

    list.remove(query);
    list.insert(0, query);

    if (list.length > 10) {
      list.removeLast();
    }

    await pref.setStringList(key, list);
  }
}
