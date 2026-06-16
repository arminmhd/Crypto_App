class SearchState {
  final List<String> recentSearches;
  final String query;

  const SearchState({required this.recentSearches, required this.query});

  factory SearchState.initial() {
    return const SearchState(recentSearches: [], query: '');
  }

  SearchState copyWith({List<String>? recentSearches, String? query}) {
    return SearchState(
      recentSearches: recentSearches ?? this.recentSearches,
      query: query ?? this.query,
    );
  }
}
